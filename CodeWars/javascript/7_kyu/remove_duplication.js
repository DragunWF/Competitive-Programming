// https://www.codewars.com/kata/5904d222e1bfd3354e000026/train/javascript

function removeDuplication(arr) {
  const counter = createCounter(arr);
  const output = [];
  for (let num of arr) {
    if (counter[num] === 1 && !output.includes(num)) {
      output.push(num);
    }
  }
  return output;
}

function createCounter(arr) {
  const counter = {};
  for (let num of arr) {
    if (num in counter) {
      counter[num]++;
    } else {
      counter[num] = 1;
    }
  }
  return counter;
}

function test() {
  console.log(removeDuplication([1, 2, 3, 2, 4, 6, 2, 6, 7]));
}

test();
