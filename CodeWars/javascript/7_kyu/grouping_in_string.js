// https://www.codewars.com/kata/5ee8ba31b44cc30032cbce04/train/javascript

const isConsecutive = (str) => {
  const seen = [];
  let prev = null;
  for (let i = 0; i < str.length; i++) {
    const current = str[i];
    if (prev === null || current !== prev) {
      if (!seen.includes(current)) {
        seen.push(current);
      } else {
        return false;
      }
    }
    prev = current;
  }
  return true;
};
