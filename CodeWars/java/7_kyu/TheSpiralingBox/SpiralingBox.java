// https://www.codewars.com/kata/63b84f54693cb10065687ae5/train/java

import java.util.ArrayList;

public class SpiralingBox {
    public static int[][] createBox(int width, int length) {
        ArrayList<ArrayList<Integer>> matrix = new ArrayList<>();
        for (int i = 0; i < length; i++) {
            ArrayList<Integer> row = new ArrayList<>();
            int maxLayer = Math.min(i + 1, length - i);
            for (int j = 0, n = 1; j < width; j++) {
                row.add(n);
                if (n < maxLayer && j + 1 < width - j - 1) {
                    n++;
                } else if (n > width - j - 1) {
                    n--;
                }
            }
            matrix.add(row);
        }
        System.out.println(matrix);
        return convert(matrix);
    }

    private static int[][] convert(ArrayList<ArrayList<Integer>> matrix) {
        int[][] output = new int[matrix.size()][matrix.get(0).size()];
        for (int i = 0; i < matrix.size(); i++) {
            for (int j = 0; j < matrix.get(i).size(); j++) {
                output[i][j] = matrix.get(i).get(j);
            }
        }
        return output;
    }
}