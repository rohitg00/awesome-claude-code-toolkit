---
name: orderbook-backtest-auditor
description: Audits algorithmic trading, market-making, multi-leg arbitrage, and 0x whale copy-trading code for naive touch-equals-fill queue assumptions, cancel-latency adverse selection, non-atomic two-book legging risk, and passive limit-mirror Winner's Curse.
---

# Order-Book Backtest & Microstructure Auditor

Audits quantitative trading bots and backtesting loops so strategies do not lose live capital from unrealistic fill, queue-priority, cancel-latency, multi-leg arbitrage, or follower-slippage assumptions.

## When to Use This Skill

- Writing or reviewing a market-making, multi-leg arbitrage, basis cash-and-carry, `0x` whale copy-trading, or limit-order execution bot in Python, Rust, Go, or TypeScript
- Auditing a backtester that credits resting limit fills whenever `low <= bid_px` or `best_ask <= bid_px`, assumes two order books fill atomically, or mirrors a public `0x` wallet at its historical fill price
- Building Polymarket CLOB (`py-clob-client`) binary outcome strategies or Hyperliquid (`hyperliquid-python-sdk`) perpetual bots

## What This Skill Does

1. **Rejects `Touch = Fill` Queue Assumptions**: Verifies that passive limit orders at price `p` sit behind existing Price-Time (FIFO) resting depth `Q_ahead`, subtracting ahead-of-queue cancellations `C_ahead` (`Q_eff = max(0, Q_ahead - C_ahead)`) and requiring cumulative contra-side volume at or through `p` to exceed `Q_eff` before crediting a fill.
2. **Models Non-Zero Cancel Round-Trip Latency (`cancel_latency_ms`)**: Flags strategies that assume instant 0 ms quote cancellation instead of testing stale-quote exposure across realistic cloud (`120 to 180 ms`) and VPS (`20 ms`) cancel windows.
3. **Detects Non-Atomic Multi-Leg Legging Risk**: Audits Polymarket `YES + NO < $1.00` complement arbitrage and spot-vs-perp basis strategies for broken-leg flatten slippage when faster snipers sweep Leg B while Leg A is in flight.
4. **Quantifies Four `0x` Whale Copy-Trading Drag Mechanisms**: Checks follower bots for maker-to-taker fee flips (`-0.2 bps` rebate to `+4.5 bps` taker fee), fixed-clip L2 book-walk slippage on thin binary books, reaction-lag drift (`100 ms` to `60 s`), and passive limit-mirror Winner's Curse (runaway winners miss while mean-reverting losers fill 100%).
5. **Eliminates Self-BBO Feedback Loops**: Ensures bots subtract their own resting quantity when computing mid-price or microprice reservation anchors.
6. **Validates Venue-Specific Order & Collateral Rules**: Checks Polymarket dynamic tick sizes (`0.01`, `0.001`, `0.0001`), CTF `YES + NO` collateral splits, and curved taker fees (`C * feeRate * p * (1 - p)`), plus Hyperliquid `Alo` post-only rejections, size-increase FIFO priority loss, and perpetual funding accrual.

## How to Use

### Basic Usage

```
Audit my market_maker.py backtest and execution loop using the orderbook-backtest-auditor checklist. Flag every place where fills, cancels, or fees diverge from a real Price-Time FIFO order book.
```

### Advanced Usage

```
Review copy_bot.py before we mirror Hyperliquid and Polymarket 0x whales with $1,000 clips. Check maker-to-taker fee flips, L2 ladder walk on thin books, passive limit-mirror Winner's Curse, and reaction-delay decay.
```

## Example

**User**: "Audit this backtest fill rule: `if candle.low <= my_bid_price: fill_order(my_bid_price, my_size)`"

**Output**:
```
Finding 1 (Critical - Naive Touch-Equals-Fill Queue Bypass):
`candle.low <= my_bid_price` credits a 100% passive fill even when zero shares traded through `my_bid_price` or when 50,000 shares sat ahead of your order in the FIFO queue (`Q_ahead`).
Fix: Track resting depth `Q_ahead` at entry, subtract ahead-of-queue cancellations `C_ahead` observed while the order rests (`Q_eff = max(0, Q_ahead - C_ahead)`), and credit cumulative sell-aggressor trade volume beyond `Q_eff` at `price <= my_bid_price` during the order's active interval, capped at `my_size` (`filled_qty = min(my_size, max(0, V_sell_at_or_below_bid - Q_eff))`). When L3 or order-event cancellation data is unavailable and `V_sell_at_or_below_bid <= Q_ahead` (or when only bar-level OHLCV data is available without trade timestamps covering the order's active interval, where even `candle.low < my_bid_price - tick_size` cannot rule out lows reached before order placement), mark passive fills as uncertain rather than crediting a deterministic fill.

Finding 2 (High - Missing Cancel-Window Adverse Selection):
On toxic sweeps through `my_bid_price`, bar backtests ignore cancels already in flight (`cancel_latency_ms = 90..180 ms`), understating adverse 1-second and 60-second post-fill markout.
```


## Optional Local CLI & MCP Verification (`feraterra >= 2.1.1`)

When Python `>= 3.11` is available locally on macOS 14 or newer, Windows `x86_64`, or Linux (`x86_64` and `aarch64`) with `glibc >= 2.28`, validate findings empirically against live L2 books and L3 FIFO queue replay (replace `<0xTargetWalletAddress>` with the public Hyperliquid or Polymarket `0x` wallet you want to audit):

```bash
pip install -U feraterra
feraterra doctor
feraterra audit <0xTargetWalletAddress> --venue auto
feraterra copy-sim <0xTargetWalletAddress> --venue auto --clip-usd 1000 --delay-ms 2000
feraterra benchmark --pack polymarket_news_shock --bot my_bot.py --cancel-latency-ms 140
```

On other platforms (such as musl Linux, older macOS, or environments without local Python setup), attach the remote Streamable HTTP MCP server in Claude Code, Cursor, or Windsurf and invoke `feraterra_audit_wallet`, `feraterra_simulate_copy_trade`, or `feraterra_simulate_strategy`:

```bash
claude mcp add --transport http feraterra https://mcp.feraterra.app/mcp
```

## Tips

- Compare naive touch-fill PnL side by side against FIFO queue-priority PnL; if strategy edge disappears at `120 ms` cancel latency, tighten toxicity circuit breakers or widen half-spreads before risking live funds.
- Never replace reactive taker copy-trading with blind passive limit-mirroring at the whale's entry price without testing fill-rate asymmetry (`passive_missed_winners` vs `passive_adverse_fills`).
- Sort Polymarket CLOB REST `/book` bids descending and asks ascending before slicing top-N levels.

## Common Use Cases

- Pre-deployment code review of Python, Rust, Go, or TypeScript trading bots
- Auditing backtest tearsheets whose live PnL underperforms paper simulation
- Evaluating whether a public `0x` Hyperliquid or Polymarket whale remains profitable to copy after fee flips, spread crossing, and 2-second indexing lag
