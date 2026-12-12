// https://www.codewars.com/kata/5886d35d4703f125a6000008/train/javascript

function isSmooth(arr) {
  let middleIndex = Math.floor(arr.length / 2);
  let middle = null;
  if (arr.length % 2 === 0) {
    middle = arr[middleIndex] + arr[middleIndex - 1];
  } else {
    middle = arr[middleIndex];
  }
  return new Set([arr[0], middle, arr[arr.length - 1]]).size === 1;
}

function test() {
  console.log(isSmooth([7, 2, 2, 5, 10, 7])); // true
  console.log(isSmooth([-5, -5, 10])); // false
}

test();
