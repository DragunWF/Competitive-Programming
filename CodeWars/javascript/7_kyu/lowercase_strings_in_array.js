// https://www.codewars.com/kata/5729fa716c7d26dc84000040/train/javascript

function arrayLowerCase(arr) {
  const output = [];
  for (let item of arr) {
    output.push(typeof item === "string" ? item.toLowerCase() : item);
  }
  return output;
}
