// The rules the CAP lessons promise, checked against the running app.
// Uses only Node.js: npm ci in homecrew-bookings, then `node --test tests/` from the repo root.
import { after, before, test } from 'node:test'
import assert from 'node:assert/strict'
import { spawn } from 'node:child_process'
import { fileURLToPath } from 'node:url'

const APP = fileURLToPath(new URL('../homecrew-bookings/', import.meta.url))
const PORT = 4104
const URL_ = `http://localhost:${PORT}/odata/v4`

// Dates in HomeCrew's time zone (UTC+8), like the handler in lesson 06.
const day = (offset = 0) => new Date(Date.now() + offset * 864e5).toLocaleDateString('en-CA', { timeZone: 'Asia/Kuala_Lumpur' })

const call = async (user, method, path, body) => {
  const headers = { 'content-type': 'application/json' }
  if (user) headers.authorization = 'Basic ' + Buffer.from(`${user}:`).toString('base64')
  const res = await fetch(`${URL_}/${path}`, { method, headers, body: body && JSON.stringify(body) })
  const text = await res.text()
  let json
  try { json = JSON.parse(text) } catch { /* plain text answer */ }
  return { status: res.status, json, error: json?.error }
}
const booking = (more) => ({ customer_ID: 'C1001', service_ID: 'SVC-AC-CLEAN', address: '8 Jalan Cempaka, Petaling Jaya', preferredDate: day(1), ...more })
const book = (more) => call('aisyah', 'POST', 'booking/Bookings', booking(more))
const move = (id, body) => call('nadia', 'PATCH', `job/Bookings(${id})`, body)

let server
before(async () => {
  let log = ''
  server = spawn(process.execPath, ['node_modules/@sap/cds/bin/serve.js', 'all', '--in-memory', '--port', String(PORT)], { cwd: APP })
  for (const out of [server.stdout, server.stderr]) out.on('data', (d) => { log += d })
  for (let i = 0; i < 80; i++) {
    if (server.exitCode !== null) break
    if (await fetch(`http://localhost:${PORT}/`).then(() => true, () => false)) return
    await new Promise((r) => setTimeout(r, 250))
  }
  throw new Error(`The app didn't start:\n${log}`)
})
after(() => server.kill())

test('lesson 05: the price list is public and read-only', async () => {
  const list = await call(null, 'GET', "booking/Services?$filter=trade eq 'AIRCON'&$select=name,price")
  assert.deepEqual(list.json.value.map((s) => s.price), ['180.00', '350.00'])
  assert.equal((await call(null, 'POST', 'booking/Services', { ID: 'SVC-X', name: 'x' })).error.code, 'ENTITY_IS_READ_ONLY')
})

test('lesson 06: a bad booking is rejected and names the field', async () => {
  const noAddress = await book({ address: undefined })
  assert.deepEqual([noAddress.error.code, noAddress.error.target], ['ASSERT_MANDATORY', 'address'])
  const noService = await book({ service_ID: 'SVC-NOPE' })
  assert.deepEqual([noService.error.code, noService.error.target], ['ASSERT_TARGET', 'service_ID'])
  for (const preferredDate of ['2020-01-01', day(0)]) assert.equal((await book({ preferredDate })).error.target, 'preferredDate')
})

test('lesson 06: only an emergency can be booked for today', async () => {
  assert.equal((await book({ service_ID: 'SVC-PLUMB-CALLOUT', preferredDate: day(0) })).status, 201)
})

test('lesson 06: the server owns the number, status and technician', async () => {
  const { json } = await book({ ID: 99, status: 'DONE', technician: 'Me' })
  assert.notEqual(json.ID, 99)
  assert.deepEqual([json.status, json.technician, json.createdBy], ['NEW', null, 'aisyah'])
})

test('lesson 07: a job moves only in the allowed order', async () => {
  const { ID } = (await book()).json
  assert.equal((await move(ID, { status: 'DONE' })).status, 409)
  assert.equal((await move(ID, { status: 'ASSIGNED' })).error.target, 'technician')
  assert.equal((await move(ID, { status: 'ASSIGNED', technician: 'Kumar' })).status, 200)
  assert.equal((await move(ID, { status: 'IN_PROGRESS' })).status, 200)
  assert.equal((await move(ID, { status: 'CANCELLED' })).status, 409)
  assert.equal((await move(ID, { status: 'DONE' })).status, 200)
  assert.equal((await move(ID, { status: 'NEW' })).status, 409)
})

test('lesson 07: an unknown job is a 404, and the server keeps running', async () => {
  assert.equal((await move(9999, { status: 'ASSIGNED', technician: 'Kumar' })).status, 404)
  assert.equal((await call('nadia', 'GET', 'job/Bookings')).status, 200)
})

test('lesson 08: each role gets only what it needs', async () => {
  const expected = [
    [null, 'GET', 'job/Bookings', 401],
    ['aisyah', 'GET', 'job/Bookings', 403],
    ['nadia', 'GET', 'job/Bookings', 200],
    ['nadia', 'DELETE', 'job/Bookings(1)', 405], // 403 until Fiori lesson 03 declares it not deletable
    [null, 'GET', 'booking/Services', 200],
    [null, 'GET', 'booking/Bookings', 401],
    ['aisyah', 'DELETE', 'booking/Bookings(1)', 403],
  ]
  for (const [user, method, path, status] of expected) assert.equal((await call(user, method, path)).status, status, `${user} ${method} ${path}`)
})

test('Fiori lesson 05: the buttons follow the same rules', async () => {
  const { ID } = (await book()).json
  const press = (action, body = {}) => call('nadia', 'POST', `job/Bookings(${ID})/JobService.${action}`, body)
  assert.equal((await press('finish')).status, 409)
  assert.equal((await press('assign')).error.target, 'technician')
  assert.equal((await press('assign', { technician: 'Kumar' })).json.status, 'ASSIGNED')
  assert.equal((await press('startWork')).json.status, 'IN_PROGRESS')
  assert.equal((await press('cancelJob')).status, 409)
  assert.equal((await press('finish')).json.status, 'DONE')
  assert.equal((await call('aisyah', 'POST', `job/Bookings(${ID})/JobService.assign`, { technician: 'Me' })).status, 403)
})

test('Business AI: triage, answers and masking against the stand-in model', async () => {
  const model = spawn('node', ['tools/stand-in-model.mjs'], { cwd: APP })
  let log = ''
  model.stdout.on('data', (d) => (log += d))
  try {
    while (!log.includes('4010')) await new Promise((r) => setTimeout(r, 50))
    const ask = (action, body) => call('nadia', 'POST', `assistant/${action}`, body)

    assert.equal((await ask('triage', { problem: 'Pipe burst, water everywhere' })).json.urgency, 'HIGH')
    assert.equal((await ask('triage', { problem: 'The ceiling fan makes a noise' })).json.needsReview, true)
    assert.equal((await ask('answer', { question: 'How long is the warranty on your work?' })).json.source, 'F2')
    assert.equal((await ask('answer', { question: 'What is the capital of France?' })).json.answer, null)

    await ask('triage', { problem: 'Tap drips, call 012-345 6789' })
    assert.match(log, /call \[PHONE\]/)
  } finally {
    model.kill()
  }
  // Model gone: a person takes over, nothing breaks.
  assert.equal((await call('nadia', 'POST', 'assistant/triage', { problem: 'Tap drips' })).json.needsReview, true)
})
