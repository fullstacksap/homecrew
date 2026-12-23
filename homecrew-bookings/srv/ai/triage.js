import { askModel } from './model.js'

const TRADES = ['AIRCON', 'PLUMBING', 'CLEANING', 'UNKNOWN']
const URGENCIES = ['NORMAL', 'HIGH']

const SYSTEM = `You sort repair requests for HomeCrew, a repair company.
Say which trade the request needs: AIRCON, PLUMBING or CLEANING.
If none of them fits, answer UNKNOWN. Don't guess.
Examples:
"Paip rumah bocor" => PLUMBING
"Sinki dan tandas tersumbat" => PLUMBING
"Penghawa dingin tidak sejuk" => AIRCON
"Cuci pejabat" => CLEANING`

const FORMAT = {
  type: 'json_schema',
  json_schema: {
    name: 'triage',
    strict: true,
    schema: {
      type: 'object',
      properties: {
        trade: { enum: TRADES },
        urgency: { enum: URGENCIES },
        summary: { type: 'string' },
      },
      required: ['trade', 'urgency', 'summary'],
      additionalProperties: false,
    },
  },
}

// What a dispatcher gets when the model can't help: a job for a person.
const byHand = (reason) => ({ trade: 'UNKNOWN', urgency: 'NORMAL', summary: null, needsReview: true, reason })

export async function triage(problem) {
  let answer
  try {
    answer = await askModel(
      [
        { role: 'system', content: SYSTEM },
        { role: 'user', content: problem },
      ],
      { response_format: FORMAT },
    )
  } catch (e) {
    return byHand(`No answer from the model: ${e.message}`)
  }
  return check(answer)
}

// Never trust the shape of an answer, even when you asked for it politely.
export function check(answer) {
  let result
  try {
    result = JSON.parse(answer)
  } catch {
    return byHand('The model did not send JSON.')
  }
  if (!TRADES.includes(result.trade) || !URGENCIES.includes(result.urgency))
    return byHand('The model sent a value we do not know.')

  const { trade, urgency, summary } = result
  return { trade, urgency, summary: String(summary ?? '').slice(0, 200), needsReview: trade === 'UNKNOWN' }
}
