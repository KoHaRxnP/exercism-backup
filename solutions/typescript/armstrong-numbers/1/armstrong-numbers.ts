export function isArmstrongNumber(number: number): boolean {
  const digits = Array.from(String(number), BigInt)
  return digits.reduce((acc, cur) => BigInt(acc) + BigInt(cur) ** BigInt(digits.length), BigInt(0)) == BigInt(number)
}
