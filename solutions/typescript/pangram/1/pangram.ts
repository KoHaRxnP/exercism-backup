export function isPangram(str: string) {
  const alphabets = Array.from({ length: 26 }, (_, i) => String.fromCharCode(i + 65))
  const upper = str.toUpperCase()
  for (const alphabet of alphabets) {
    if (!upper.includes(alphabet)) return false
  }
  return true
}
