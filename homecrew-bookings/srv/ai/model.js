// The only file that knows where the model is.
const URL = process.env.MODEL_URL ?? 'http://localhost:4010/v1/chat/completions'

export async function askModel(messages, options = {}) {
  const res = await fetch(URL, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ messages, ...options }),
    signal: AbortSignal.timeout(10_000),
  })
  if (!res.ok) throw new Error(`Model answered ${res.status}`)
  const { choices } = await res.json()
  return choices[0].message.content
}
