// https://www.codewars.com/kata/57b2020eb69bfcbf64000375/train/javascript

function nextLetter(str) {
  const alphabets = "abcdefghijklmnopqrstuvwxyz";
  const lowercase = alphabets.split("");
  const uppercase = alphabets.toUpperCase().split("");
  const output = [];
  for (let char of str) {
    if (lowercase.includes(char)) {
      output.push(lowercase[(lowercase.indexOf(char) + 1) % 26]);
    } else if (uppercase.includes(char)) {
      output.push(uppercase[(uppercase.indexOf(char) + 1) % 26]);
    } else {
      output.push(char);
    }
  }
  return output.join("");
}
