export class Anagram {
  subject: string = '';
  
  constructor(input: string) {
    this.subject = input.toUpperCase()
  }

  public matches(...potentials: string[]): string[] {
    const chars = [...this.subject].sort();
    return potentials.filter((potential) => {
      const upper = potential.toUpperCase()
      const sorted = [...upper].sort()
      return this.subject !== upper
          && chars.length == sorted.length
          && chars.every((v, i) => v === sorted[i])
    })
  }
}
