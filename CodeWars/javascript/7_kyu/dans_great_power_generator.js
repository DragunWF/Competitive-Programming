// https://www.codewars.com/kata/582c42e0f000e54a7d000086

function danspower(num, power) {
  let result = Math.pow(num, power);
  if (result % 2 !== 0) {
    const remainder = result % 10;
    if (remainder < 5) {
      result -= remainder;
    } else {
      result += 10 - remainder;
    }
  }
  return result;
}
