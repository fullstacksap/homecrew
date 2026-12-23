// Runs every example through the real triage code and counts what's right.
import { readFile } from 'node:fs/promises'
import { triage } from '../srv/ai/triage.js'

const GOAL = 0.9
const cases = JSON.parse(await readFile(new URL('golden.json', import.meta.url)))

let right = 0
for (const { text, trade, urgency } of cases) {
  const got = await triage(text)
  const ok = got.trade === trade && got.urgency === urgency
  if (ok) right++
  else console.log(`WRONG  ${text}\n       expected ${trade}/${urgency}, got ${got.trade}/${got.urgency}`)
}

const score = right / cases.length
console.log(`\n${right} of ${cases.length} right (${Math.round(score * 100)}%), goal ${GOAL * 100}%`)
process.exitCode = score >= GOAL ? 0 : 1
