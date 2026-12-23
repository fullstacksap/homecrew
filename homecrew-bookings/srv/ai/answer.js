import cds from '@sap/cds'
import { askModel } from './model.js'

const words = (text) => text.toLowerCase().match(/[a-z-]{4,}/g) ?? []

// Step 1: find the facts that could help. Three are enough for one question.
async function findFacts(question) {
  const facts = await SELECT.from(cds.entities('homecrew').Facts)
  const asked = words(question)
  return facts
    .map((fact) => ({ ...fact, hits: asked.filter((w) => fact.text.toLowerCase().includes(w)).length }))
    .filter((fact) => fact.hits > 0)
    .sort((a, b) => b.hits - a.hits)
    .slice(0, 3)
}

const PROMPT = (facts) => `You answer questions from HomeCrew customers.
Use only the facts below. Start your answer with the number of the fact you used.
If the facts don't answer the question, reply NOT_IN_FACTS.
FACTS:
${facts.map((f) => `${f.ID}: ${f.text}`).join('\n')}`

const askDispatcher = { answer: null, source: null, needsReview: true }

export async function answer(question) {
  const facts = await findFacts(question)
  if (!facts.length) return askDispatcher

  // Step 2: let the model answer from these facts only.
  const reply = await askModel([
    { role: 'system', content: PROMPT(facts) },
    { role: 'user', content: question },
  ])

  // Step 3: an answer without a fact we sent isn't an answer.
  const [, source, text] = reply.match(/^(F\d+): (.+)$/s) ?? []
  if (!facts.some((f) => f.ID === source)) return askDispatcher
  return { answer: text, source, needsReview: false }
}
