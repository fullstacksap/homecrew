// A tiny integration flow, step by step, the way an iFlow does it:
// map -> split -> skip what we've had -> convert -> send -> retry or park.
import { execFileSync } from 'node:child_process'
import { existsSync, readFileSync, writeFileSync } from 'node:fs'

const RECEIVER = process.env.RECEIVER ?? 'http://localhost:4004/odata/v4/booking/Bookings'
const LOGIN = 'Basic ' + Buffer.from('aisyah:').toString('base64')
const DONE = 'flow/done.json'
const TRIES = 3

const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms))
const log = (id, status, text = '') => console.log(`${id}  ${status.padEnd(9)} ${text}`)

// 1. Map the whole file.
execFileSync('npm', ['run', '-s', 'map'], { shell: process.platform === 'win32' })
const xml = readFileSync('mapping/bookings.xml', 'utf8')

// 2. Split: one message per booking, so one bad booking can't stop the others.
const bookings = xml.match(/<Booking [\s\S]*?<\/Booking>/g) ?? []

// 3. Remember what was delivered, so a second run doesn't book twice.
const done = existsSync(DONE) ? JSON.parse(readFileSync(DONE, 'utf8')) : {}

const text = (s) => s.replaceAll('&lt;', '<').replaceAll('&gt;', '>').replaceAll('&amp;', '&')
const toJson = (booking) =>
  Object.fromEntries([...booking.matchAll(/<(\w+)>([^<]*)<\/\1>/g)].map(([, name, value]) => [name, text(value)]))

async function send(id, body) {
  for (let attempt = 1; attempt <= TRIES; attempt++) {
    let problem
    try {
      const res = await fetch(RECEIVER, {
        method: 'POST',
        headers: { 'content-type': 'application/json', authorization: LOGIN },
        body: JSON.stringify(body),
        signal: AbortSignal.timeout(5000),
      })
      if (res.ok) return { ok: true, booking: (await res.json()).ID }
      const { error } = await res.json().catch(() => ({}))
      problem = `${res.status} ${error?.message ?? res.statusText}`
      // 4xx: our message is wrong. Sending it again won't make it right.
      if (res.status < 500) return { ok: false, problem }
    } catch (e) {
      problem = e.cause?.code ?? e.message
    }
    // 5xx or no answer: the other side has a problem. That may pass.
    if (attempt < TRIES) {
      log(id, 'RETRY', `${problem}, try ${attempt} of ${TRIES}`)
      await wait(1000 * 2 ** (attempt - 1))
    } else return { ok: false, problem }
  }
}

let failed = 0
for (const booking of bookings) {
  const id = booking.match(/externalId="([^"]+)"/)[1]
  if (done[id]) {
    log(id, 'SKIPPED', `already booked as ${done[id]}`)
    continue
  }
  const result = await send(id, toJson(booking))
  if (result.ok) {
    done[id] = result.booking
    writeFileSync(DONE, JSON.stringify(done, null, 2))
    log(id, 'COMPLETED', `booking ${result.booking}`)
  } else {
    failed++
    log(id, 'FAILED', result.problem)
  }
}
process.exitCode = failed ? 1 : 0
