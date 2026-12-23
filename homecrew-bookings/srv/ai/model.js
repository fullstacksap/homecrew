import { mask } from './mask.js'

// The only file that knows where the model is, so nothing leaves without passing mask().
const URL = process.env.MODEL_URL ?? 'http://localhost:4010/v1/chat/completions'

export async function askModel(messages, options = {}) {
  const safe = messages.map((m) => ({ ...m, content: mask(m.content) }))
  const res = await fetch(URL, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ messages: safe, ...options }),
    signal: AbortSignal.timeout(10_000),
  })
  if (!res.ok) throw new Error(`Model answered ${res.status}`)
  const { choices } = await res.json()
  return choices[0].message.content
}
