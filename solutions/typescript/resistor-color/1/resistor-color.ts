export const colorCode = (color: (typeof COLORS)[number]) => {
  return COLORS.findIndex((c) => c == color)
}

export const COLORS = [
  'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white',
] as const;
