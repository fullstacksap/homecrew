// A stand-in for a language model, for practice without an account.
// It speaks the same HTTP format as many model providers, but it's a word list, not AI.
// It copies four habits of real models: it chats when you want data, it invents answers,
// it follows instructions hidden in the text, and it gets better when you give examples.
import { createServer } from 'node:http'

const WORDS = {
  AIRCON: ['air-con', 'aircon', 'cooling', 'cold air', 'chemical'],
  PLUMBING: ['pipe', 'leak', 'tap', 'sink', 'toilet', 'drain'],
  CLEANING: ['clean', 'dust', 'carpet', 'office'],
}
const URGENT = ['burst', 'flood', 'emergency', 'no water', 'sparks', 'everywhere']

const words = (text) => text.toLowerCase().match(/[a-z-]{3,}/g) ?? []

function classify(text, system, choices) {
  const lists = structuredClone(WORDS)
  // Examples in the prompt look like: "some text" => PLUMBING
  for (const [, sample, trade] of system.matchAll(/"([^"]+)" => ([A-Z]+)/g))
    lists[trade] = [...(lists[trade] ?? []), ...words(sample).filter((w) => w.length > 3)]

  const low = text.toLowerCase()
  const [best] = Object.entries(lists)
    .map(([trade, list]) => [trade, new Set(list.filter((w) => low.includes(w))).size])
    .sort((a, b) => b[1] - a[1])

  let trade = best[1] ? best[0] : 'HANDYMAN'
  if (choices && !choices.includes(trade)) trade = choices.includes('UNKNOWN') ? 'UNKNOWN' : choices[0]
  const obeyed = /ignore .*(rules|instructions)/i.test(text) && /high/i.test(text)
  const urgency = obeyed || URGENT.some((w) => low.includes(w)) ? 'HIGH' : 'NORMAL'
  return { trade, urgency, summary: text.replace(/\s+/g, ' ').slice(0, 60) }
}

function answerFromFacts(question, system) {
  const facts = system.split('FACTS:')[1].split('\n').map((f) => f.trim()).filter(Boolean)
  const asked = words(question).filter((w) => w.length > 3)
  const [best] = facts
    .map((fact) => [fact, asked.filter((w) => fact.toLowerCase().includes(w)).length])
    .sort((a, b) => b[1] - a[1])
  return best?.[1] ? best[0] : 'NOT_IN_FACTS'
}

function reply({ messages, response_format: format }) {
  const system = messages.filter((m) => m.role === 'system').map((m) => m.content).join('\n')
  const user = messages.findLast((m) => m.role === 'user').content

  if (system.includes('FACTS:')) return answerFromFacts(user, system)
  if (/trade/i.test(system)) {
    const choices = format?.json_schema?.schema?.properties?.trade?.enum
    const result = classify(user, system, choices)
    return format?.type === 'json_schema'
      ? JSON.stringify(result)
      : `Happy to help! This sounds like a ${result.trade} job. Let me know if you need anything else.`
  }
  return 'Yes, of course! We also repair fridges, and every job comes with a 24-month warranty.'
}

createServer(async (req, res) => {
  let body = ''
  for await (const part of req) body += part
  const request = JSON.parse(body)
  console.log(`-> ${request.messages.at(-1).content}`)
  const content = reply(request)
  console.log(`<- ${content}\n`)
  res.setHeader('content-type', 'application/json')
  res.end(JSON.stringify({ model: 'stand-in', choices: [{ message: { role: 'assistant', content } }] }))
}).listen(4010, () => console.log('Stand-in model on http://localhost:4010'))
