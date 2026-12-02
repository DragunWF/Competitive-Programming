// https://www.codewars.com/kata/59b710ed70a3b7dd8f000027/train/javascript

function isAllPossibilities(nums) {
  const sortedNums = [...nums];
  sortedNums.sort((a, b) => a - b);
  console.log(sortedNums);
  for (let i = 0; i < sortedNums.length; i++) {
    if (sortedNums[i] !== i) {
      return false;
    }
  }
  return true;
}

function test() {
  console.log(
    isAllPossibilities([
      57, 18, 42, 8, 53, 41, 7, 13, 58, 15, 33, 24, 3, 20, 25, 65, 49, 2, 37,
      32, 10, 54, 6, 38, 55, 40, 23, 43, 61, 51, 27, 11, 9, 60, 28, 44, 47, 30,
      31, 0, 36, 1, 19, 48, 35, 26, 4, 5, 12, 63, 62, 56, 14, 46, 52, 50, 34,
      29, 39, 17, 22, 16, 21, 59, 45, 64,
    ]),
  );
}

test();
