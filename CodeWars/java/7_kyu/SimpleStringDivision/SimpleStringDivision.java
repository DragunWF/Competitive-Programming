// https://www.codewars.com/kata/5b8be3ae36332f341e00015e/train/java

public class SimpleStringDivision {
    public static int solve(String s, int k) {
        String[] strNums = s.split(" ");
        int divisibleCount = 0;
        for (int i = 0; i < strNums.length; i++) {
            for (int j = 0; j < strNums.length; j++) {
                if (i == j) {
                    continue;
                }
                int combined = Integer.parseInt(strNums[i] + strNums[j]);
                if (combined % k == 0) {
                    divisibleCount++;
                }
            }
        }
        return divisibleCount;
    }
}