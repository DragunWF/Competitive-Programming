// https://www.codewars.com/kata/56a75b91688b49ad94000015/train/java

public class Kata {
    public static boolean abundantNumber(int num) {
        int sumOfProperDivisors = 1;
        for (int i = 2; i < num; i++) {
            if (num % i == 0) {
                sumOfProperDivisors += i;
            }
        }
        return sumOfProperDivisors > num;
    }
}