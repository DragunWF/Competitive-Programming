// https://www.codewars.com/kata/57a23e3753ba332b8e0008da/train/java

import java.util.ArrayList;
import java.util.Collections;
import java.util.Objects;

public class Kata {
    public static String helpZoom(final int[] key) {
        int root = (int) Math.sqrt(key.length);
        if (key.length == 0 || root * root != key.length) {
            return "No";
        }

        for (int i = 0; i < key.length / 2; i++) {
            if (key[i] != key[key.length - 1 - i]) {
                return "No";
            }
        }
        return "Yes";
    }

    public static String helpZoomOld(final int[] key) {
        System.out.println(arrToList(key));
        ArrayList<Integer> firstHalf = new ArrayList<>();
        ArrayList<Integer> secondHalf = new ArrayList<>();
        for (int i = 0; i < key.length; i++) {
            if (key.length % 2 != 0 && i == key.length / 2) {
                continue;
            }
            if (i < key.length / 2) {
                firstHalf.add(key[i]);
            } else {
                secondHalf.add(key[i]);
            }
        }
        Collections.reverse(secondHalf);
        System.out.println(firstHalf);
        System.out.println(secondHalf);
        for (int i = 0; i < firstHalf.size(); i++) {
            if (!Objects.equals(firstHalf.get(i), secondHalf.get(i))) {
                return "No";
            }
        }
        return "Yes";
    }

    private static ArrayList<Integer> arrToList(int[] nums) {
        ArrayList<Integer> arr = new ArrayList<>();
        for (int num : nums) {
            arr.add(num);
        }
        return arr;
    }
};