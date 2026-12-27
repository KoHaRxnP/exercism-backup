export function isLeap(year: number) {
  if (year < 0) throw new Error('Year must be 0 or greater')
  if (year % 100 == 0) return year % 400 == 0
  if (year % 4 == 0) return true
  return false
}
