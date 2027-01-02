---
name: first-background-worker
description: Add a first background worker when an export or report outlives its HTTP request. Choose where the job can run and verify recovery across processes after a lost reply.
---

# Finish the report after the tab closes

A report takes 90 seconds. The request times out after 10. How does the customer get the file tomorrow?

If the customer has already requested the report, check its status with the original key and account first. Don’t create another request while investigating.

## Check where the work can run

Trace the route to the slow function. Find the request deadline, the required completion time and where the result lives. Check the deployment configuration for an existing queue, a process that can stay up and storage that survives a restart. Ask about anything the repository cannot establish.

- Keep short work in the request. A browser worker can handle CPU work if closing the tab can cancel it.
- Use an existing queue if it meets the deadline. Check how its API handles a lost reply in an isolated test environment.
- For a first worker on one machine, the app and a separate process can share SQLite on a private, persistent local disk. Try the optional example below.
- For disposable or separate hosts, look for a shared database or durable queue and a worker runtime. A background promise in the route can disappear when the request ends.

## Move one report out of the request

1. Authorize the caller. Before the first export POST, save a private, account-scoped draft on the server with a stable key, the exact input (or an immutable reference to it) and the job version. Keep that revision available after the tab closes.
2. Commit the owner, key, immutable input and job version together. Let workers claim that row directly, or write an outbox entry in the same transaction and have a relay retry delivery to the queue. Deduplicate repeated deliveries by owner and key.
3. Return HTTP 202 and a status URL after commit. Reuse the receipt on a matching retry. Return 409 if the input or version differs. If the reply is missing, recheck access and look up the submission using the saved draft. Stop if the original draft is unavailable or you can’t tell whether it committed.
4. Move the slow function to a separate process. Use the queue's claim and retry mechanism. Publish the result under a stable identity and record success only after the output is readable. Make external effects idempotent since a worker can stop between writing and acknowledging.
5. Authorize every status and download request. Reopen the page with the same job ID. Show pending, a useful failure or the saved result.

## Test the handoff

Get permission to test on a disposable queue with synthetic data. Keep the test separate from real work.

Stop the submitting process after commit, before any queue notification or response. Close the tab. Sign back in from a fresh session with no form state. Reopen the original draft and check its key, input and version. Restart any relay and verify a worker can claim the job without a second POST. Try conflicting input and verify the first request is intact. Finish it, restart the reader and check for one stored result. In the app, also test an unauthorized reader and interrupt the worker after writing output but before acknowledgement.

### Optional local example

Primitive Systems provides the [MIT-licensed example worker](https://www.npmjs.com/package/@primitivesystemsdev/first-worker/v/0.52.0). Its synthetic invoice is deliberately small. Use a fresh private directory outside the app on macOS or Linux with Node 24.24+ on 24.x or 26.15.1+ on 26.x and npm 11. Review the package and get permission to download and run it first.

```sh
npx --workspaces=false --ignore-scripts --yes @primitivesystemsdev/first-worker@0.52.0 --init --example
```

Review the generated report, worker and job definition under `invoice-worker/` and the [recovery check](references/replay.mjs). Run the check from the skill directory with the absolute path to that fresh example. It runs local code with your permissions and creates a SQLite queue in the example. Use no other worker.

```sh
node references/replay.mjs "/absolute/path/to/invoice-worker"
```

Expect one stored result for three amounts totaling 250 cents. The example compares exact input bytes, so even a formatting change conflicts. The check discards a receipt and reopens `sample.json` to confirm the original request in a separate process. It leaves the sample available for inspection. Stop on failure and preserve the folder. Report which checks ran and which still need the real app, including authorization and recovery after writing output but before acknowledgement.
