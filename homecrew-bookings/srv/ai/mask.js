// Order matters: the longest patterns first.
const PATTERNS = [
  [/[\w.+-]+@[\w-]+\.[\w.]+/g, '[EMAIL]'],
  [/\b\d{6}-?\d{2}-?\d{4}\b/g, '[IC_NUMBER]'],
  [/(?:\+?6[05][ -]?|\b0)\d{1,2}[ -]?\d{3,4}[ -]?\d{4}\b/g, '[PHONE]'],
]

export const mask = (text) => PATTERNS.reduce((t, [pattern, label]) => t.replace(pattern, label), text)
