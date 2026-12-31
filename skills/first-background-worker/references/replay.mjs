// Run only against a reviewed, freshly generated synthetic invoice example.
import assert from 'node:assert/strict'
import { execFileSync } from 'node:child_process'
import { readFileSync, readdirSync } from 'node:fs'
import { isAbsolute, join } from 'node:path'

const cwd = process.argv[2]
assert(cwd && isAbsolute(cwd), 'Pass the absolute path to the fresh invoice-worker directory')
const files = readdirSync(join(cwd, 'first-job'))
assert(!files.some(name => name.startsWith('requests.sqlite')), 'Use a fresh example. Keep the existing queue intact.')

// The fixed key and sample file stand in for the app's saved draft.
function readSample() {
  const bytes = readFileSync(join(cwd, 'sample.json'))
  assert.deepEqual(JSON.parse(bytes), [50, 75, 125])
  return bytes
}

const worker = 'first-job/worker.mjs'
const id = 'invoice-1'
function run(action, bytes = readSample()) {
  const args = action === 'summary' ? [worker, action] : [worker, action, id]
  return JSON.parse(execFileSync(process.execPath, args, { cwd, input: bytes, timeout: 15000 }))
}

// Discard the receipt. Recover using only the original key and input.
execFileSync(process.execPath, [worker, 'request', id], {
  cwd, input: readSample(), stdio: ['pipe', 'ignore', 'inherit'], timeout: 15000
})
const pending = { id, status: 'pending' }
assert.deepEqual(run('confirm'), pending)

// A successful comparison can report a conflict even when the process exits 0.
const reformatted = Buffer.concat([readSample(), Buffer.from('\n')])
assert.deepEqual(run('confirm', reformatted), { id, status: 'conflict' })
assert.deepEqual(run('confirm'), pending)

const receipt = run('work-checked')
assert.equal(receipt.id, id)
assert.equal(receipt.status, 'succeeded')
assert.deepEqual(run('confirm'), receipt)
assert.deepEqual(run('result-checked'), { count: 3, total: 250 })
assert.deepEqual(run('summary'), { pending: 0, completed: 1 })
console.log('Recovered one stored result for three amounts totaling 250 cents.')
