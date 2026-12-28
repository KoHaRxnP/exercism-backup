export function hey(message: string): string {
  const ask = message.trim().endsWith("?")
  const match = message.match(/[A-Za-z]/g)
  const shout = match === null
                  ? false
                  : match.reduce((acc, cur) => acc && (cur.toUpperCase() == cur), true)
  console.log(match)
  if (message.trim() == "") return "Fine. Be that way!"
  if (ask && shout) return "Calm down, I know what I'm doing!"
  if (ask) return "Sure."
  if (shout) return "Whoa, chill out!"
  return "Whatever."
}
