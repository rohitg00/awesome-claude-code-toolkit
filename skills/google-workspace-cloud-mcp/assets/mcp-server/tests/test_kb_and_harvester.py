"""
Tests for the read-only SQL guard and the Gmail harvest sweep.

The guard is also run against a real SQLite database (the engine behind D1),
so each attack is shown to change nothing, not only to be refused by a regex.
"""

import asyncio
import os
import sqlite3
import sys

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import harvester  # noqa: E402
import kb  # noqa: E402
import workspace  # noqa: E402

MAILBOX = "alice@example.com"
ALIAS = "estimating@example.com"
OUTSIDER = "owner@client.test"
SEED_ROWS = 3


@pytest.fixture
def db():
    con = sqlite3.connect(":memory:")
    con.execute("CREATE TABLE comm_events (id TEXT, subject TEXT, updated_at TEXT)")
    con.executemany("INSERT INTO comm_events VALUES (?, ?, ?)",
                    [(str(i), f"subject {i}", "2026-01-01") for i in range(SEED_ROWS)])
    con.commit()
    yield con
    con.close()


def row_count(con):
    return con.execute("SELECT COUNT(*) FROM comm_events").fetchone()[0]


# -- the SQL guard -----------------------------------------------------------

WRITE_ATTEMPTS = [
    "DELETE FROM comm_events",
    # the reported bypass: a newline, not a space, after the keyword
    "WITH x AS (SELECT 1 LIMIT 1) DELETE\nFROM comm_events",
    "WITH x AS (SELECT 1 LIMIT 1) DELETE\tFROM comm_events",
    "WITH x AS (SELECT 1) DELETE/**/FROM comm_events",
    "WITH x AS (SELECT 1) UPDATE\ncomm_events SET subject = 'x'",
    "WITH x AS (SELECT 1) INSERT\nINTO comm_events VALUES ('9','9','9')",
    "WITH x AS (SELECT 1) REPLACE\nINTO comm_events VALUES ('9','9','9')",
    "SELECT 1; DROP TABLE comm_events",
    "SELECT 1;\nDELETE FROM comm_events",
    "select 1 /* ' */ ; delete from comm_events -- '",
    "PRAGMA writable_schema = 1",
    "DROP\nTABLE comm_events",
    "SELECT 1 -- \n; DELETE FROM comm_events",
    "",
    "   ",
    None,
]


@pytest.mark.parametrize("sql", WRITE_ATTEMPTS)
def test_write_attempts_are_refused_and_change_nothing(db, sql):
    with pytest.raises(kb.KBError):
        guarded = kb.guard_read_only(sql)
        # Reached only if the guard let it through: the wrapped form must
        # still be unable to write.
        try:
            db.executescript(guarded)
        except sqlite3.Error:
            pass
        assert row_count(db) == SEED_ROWS
        raise AssertionError(f"guard accepted: {sql!r}")
    assert row_count(db) == SEED_ROWS


def test_subquery_wrap_blocks_a_write_even_without_the_keyword_check(db):
    """The second line of defence, tested on its own."""
    wrapped = "SELECT * FROM (\nWITH x AS (SELECT 1) DELETE FROM comm_events\n) LIMIT 5"
    with pytest.raises(sqlite3.Error):
        db.execute(wrapped)
    assert row_count(db) == SEED_ROWS


READS = [
    ("SELECT * FROM comm_events", SEED_ROWS),
    ("select id from comm_events where subject like 'subject%';", SEED_ROWS),
    ("WITH recent AS (SELECT * FROM comm_events) SELECT id FROM recent", SEED_ROWS),
    # write words inside data and inside column names are not statements
    ("SELECT 'please delete this; update later' AS note", 1),
    ("SELECT updated_at FROM comm_events", SEED_ROWS),
    ("SELECT replace(subject, 'subject', 's') FROM comm_events", SEED_ROWS),
    ("SELECT id FROM comm_events -- delete nothing\n", SEED_ROWS),
    ("SELECT id FROM comm_events ORDER BY id LIMIT 2", 2),
]


@pytest.mark.parametrize("sql,expected", READS)
def test_reads_pass_and_run_on_sqlite(db, sql, expected):
    assert len(db.execute(kb.guard_read_only(sql)).fetchall()) == expected


@pytest.mark.parametrize("limit,expected", [
    (2, 2), (0, 1), (-5, 1), (10_000_000, SEED_ROWS), ("abc", SEED_ROWS), (None, SEED_ROWS)])
def test_limit_is_always_applied_and_bounded(db, limit, expected):
    guarded = kb.guard_read_only("SELECT * FROM comm_events", limit)
    assert len(db.execute(guarded).fetchall()) == expected
    assert int(guarded.rsplit("LIMIT", 1)[1]) <= kb._SQL_LIMIT_MAX


# -- the Gmail sweep ---------------------------------------------------------

class FakeGmail:
    """Answers gmail_search and gmail_message_ids from a list of messages,
    honouring the after:/before: window and the result cap."""

    def __init__(self, messages):
        self.messages = sorted(messages, key=lambda m: -m["epoch"])
        self.queries = []

    def _window(self, query):
        parts = dict(p.split(":", 1) for p in query.split() if ":" in p)
        return int(parts["after"]), int(parts["before"]), parts.get("has") == "attachment"

    def _match(self, query):
        after, before, attachment_only = self._window(query)
        return [m for m in self.messages if after < m["epoch"] < before
                and (m["attachment"] or not attachment_only)]

    async def search(self, email, query, max_results=25):
        self.queries.append(query)
        return [dict(m) for m in self._match(query)[:max_results]]

    async def ids(self, email, query, max_results):
        return [m["id"] for m in self._match(query)[:max_results]]


def message(i, epoch, sender=OUTSIDER, to=MAILBOX, labels=("INBOX",), attachment=False):
    return {"id": f"m{i}", "epoch": epoch, "ts": f"t{epoch}", "from": sender, "to": to,
            "cc": "", "subject": f"s{i}", "thread_id": f"th{i}", "labels": list(labels),
            "attachment": attachment}


def run_sweep(monkeypatch, gmail, cursor, now):
    """Run one sweep. Returns (rows written, cursor saved, error saved)."""
    saved = {}

    async def get_cursor(source, scope):
        return str(cursor)

    async def set_cursor(source, scope, value, seen=0, error=None):
        saved.update(cursor=value, error=error)

    async def upsert_many(table, columns, rows, conflict_key=None):
        saved["rows"] = [dict(zip(columns, r)) for r in rows]

    class Clock(harvester.datetime):
        @classmethod
        def now(cls, tz=None):
            return harvester.datetime.fromtimestamp(now, tz)

    class NoTags:
        def tag(self, **kwargs):
            return None

    monkeypatch.setattr(harvester, "get_cursor", get_cursor)
    monkeypatch.setattr(harvester, "set_cursor", set_cursor)
    monkeypatch.setattr(harvester.kb, "upsert_many", upsert_many)
    monkeypatch.setattr(harvester, "datetime", Clock)
    monkeypatch.setattr(workspace, "gmail_search", gmail.search)
    monkeypatch.setattr(workspace, "gmail_message_ids", gmail.ids)
    asyncio.run(harvester.sweep_gmail(MAILBOX, NoTags(), 2, False))
    return saved.get("rows", []), saved.get("cursor"), saved.get("error")


START = 1_000_000        # cursor before the run
DAY = 86_400


def test_direction_and_attachment_come_from_gmail(monkeypatch):
    gmail = FakeGmail([
        message(1, START + 10),
        message(2, START + 20, sender=MAILBOX, to=OUTSIDER, labels=("SENT",)),
        # sent through an alias: From is not the mailbox address
        message(3, START + 30, sender=ALIAS, to=OUTSIDER, labels=("SENT",)),
        message(4, START + 40, attachment=True),
    ])
    rows, _, error = run_sweep(monkeypatch, gmail, START, START + 100)
    by_id = {r["id"].split(":")[1]: r for r in rows}
    assert error is None
    assert by_id["m1"]["direction"] == "inbound" and by_id["m1"]["counterparty"] == OUTSIDER
    assert by_id["m2"]["direction"] == "outbound"
    assert by_id["m3"]["direction"] == "outbound" and by_id["m3"]["counterparty"] == OUTSIDER
    assert [by_id[k]["has_attachment"] for k in ("m1", "m2", "m3", "m4")] == [0, 0, 0, 1]


def test_no_message_is_skipped_when_a_mailbox_exceeds_the_cap(monkeypatch):
    cap = 50
    monkeypatch.setattr(harvester, "GMAIL_SWEEP_CAP", cap)
    total = cap * 5            # five times what one pass reads
    gmail = FakeGmail([message(i, START + (i + 1) * 600) for i in range(total)])
    now = START + 2 * DAY
    recorded, cursor = set(), START
    for _ in range(40):        # repeated runs, as the scheduler would make
        rows, cursor, error = run_sweep(monkeypatch, gmail, cursor, now)
        assert error is None
        recorded.update(r["id"] for r in rows)
        cursor = int(cursor)
        if cursor >= now:
            break
    assert cursor >= now, "the cursor reached the present"
    assert len(recorded) == total, "every message was recorded"


def test_cursor_does_not_pass_unread_mail(monkeypatch):
    cap = 50
    monkeypatch.setattr(harvester, "GMAIL_SWEEP_CAP", cap)
    gmail = FakeGmail([message(i, START + (i + 1) * 600) for i in range(cap * 3)])
    rows, cursor, _ = run_sweep(monkeypatch, gmail, START, START + 2 * DAY)
    read = {r["id"].split(":")[1] for r in rows}
    older_than_cursor = {m["id"] for m in gmail.messages if m["epoch"] <= int(cursor)}
    assert older_than_cursor <= read


def test_empty_mailbox_advances_the_cursor(monkeypatch):
    rows, cursor, error = run_sweep(monkeypatch, FakeGmail([]), START, START + DAY)
    assert rows == [] and int(cursor) == START + DAY and error is None
