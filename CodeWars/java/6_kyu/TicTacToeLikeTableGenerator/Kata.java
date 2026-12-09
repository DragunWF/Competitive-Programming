// https://www.codewars.com/kata/5b817c2a0ce070ace8002be0/train/java

public class Kata {
    public static String displayBoard(final char[] board, int width) {
        StringBuilder output = new StringBuilder();
        StringBuilder row = new StringBuilder();

        for (int i = 0, nth = 1; i < board.length; i++, nth++) {
            row.append(' ').append(board[i]).append(' ');

            if (nth % width == 0) {
                output.append(row);

                if (i < board.length - 1) {
                    output.append('\n');
                    for (int j = 0; j < row.length(); j++) {
                        output.append('-');
                    }
                    output.append('\n');
                }

                row.setLength(0);
            } else {
                row.append('|');
            }
        }
        return output.toString();
    }
}
