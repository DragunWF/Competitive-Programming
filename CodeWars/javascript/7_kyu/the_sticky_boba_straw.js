// https://www.codewars.com/kata/6afbc38d33f5e4675bb7d3ca/train/javascript

function bobasDrunk(width, bobas) {
  let currentWidth = width;
  let totalBobasDrank = 0;
  for (let boba of bobas) {
    if (boba <= currentWidth) {
      totalBobasDrank++;
      currentWidth--;
    } else {
      break;
    }
  }
  return totalBobasDrank;
}

function test() {
  console.log(bobasDrunk(5, [2, 2, 4, 1])); // 2
  console.log(bobasDrunk(7, [4, 5, 4])); // 3
}

test();
