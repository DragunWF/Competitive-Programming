// https://www.codewars.com/kata/59c0cdbd5fb133c82b00007d/train/javascript

function ensureEven(n) {
  const rounded = Math.round(n);
  if (rounded % 2 === 0) {
    return rounded;
  }
  return rounded > 0 ? rounded + 1 : rounded - 1;
}
