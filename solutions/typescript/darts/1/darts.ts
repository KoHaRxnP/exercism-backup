function pythagorean(x: number, y: number): number {
  return Math.sqrt(x ** 2 + y ** 2)
}

export function score(x: number, y: number): number {
  if (10 < pythagorean(x, y)) return 0
  if (5 < pythagorean(x, y)) return 1
  if (1 < pythagorean(x, y)) return 5
  return 10
}
