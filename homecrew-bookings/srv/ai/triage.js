import { askModel } from './model.js'

const SYSTEM = `You sort repair requests for HomeCrew, a repair company.
Say which trade the request needs: AIRCON, PLUMBING or CLEANING.`

export async function triage(problem) {
  const answer = await askModel([
    { role: 'system', content: SYSTEM },
    { role: 'user', content: problem },
  ])
  return { answer }
}
