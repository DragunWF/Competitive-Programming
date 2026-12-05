/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    public Integer calculateRecipeSum(List<String> recipeLines) {
        if (recipeLines == null || recipeLines.size() == 0) {
            return 0;
        }
        Integer total = 0;
        for (String recipe : recipeLines) {
            String firstIntegerStr = null;
            String secondIntegerStr = null;
            for (Integer i = 0; i < recipe.length(); i++) {
                String character = recipe.substring(i, i + 1);
                if (this.isDigit(character)) {
                    if (firstIntegerStr != null) {
                        secondIntegerStr = character;
                    } else {
                        firstIntegerStr = character;
                    }
                }
            }
            if (firstIntegerStr != null && secondIntegerStr != null) {
                total += Integer.valueOf(firstIntegerStr + secondIntegerStr);
            }
        }
        return total;
    }

    private Boolean isDigit(String character) {
        List<String> digits = new List<String>{
            '0', '1', '2', '3', '4', '5',
            '6', '7', '8', '9'
        };
        return digits.contains(character);
    }
}