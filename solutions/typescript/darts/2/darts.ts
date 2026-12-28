export function score(x: number, y: number): number {
  const distance = Math.sqrt(x ** 2 + y ** 2)
  if (10 < distance) return 0
  if (5 < distance) return 1
  if (1 < distance) return 5
  return 10
}
