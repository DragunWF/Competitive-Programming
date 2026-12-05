/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    public Integer countValidCandyCanes(List<String> candyCaneList) {
        System.debug(candyCaneList);
        Integer validCount = 0;
        for (String candy : candyCaneList) {
            if (this.isValid(candy)) {
                validCount++;
            }    
        }
        return validCount;
    }

    private Boolean isValid(String candy) {
        if (candy.length() == 0 || Math.mod(candy.length(), 2) != 0) {
            return false;
        }
        for (Integer i = 1; i < candy.length(); i += 2) {
            String startChar = candy.substring(i - 1, i);
            String endChar = candy.substring(i, i + 1);
            if (startChar != 'R' || endChar != 'W') {
                return false;
            }
        }
        return true;
    }
}