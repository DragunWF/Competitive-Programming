/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    public Boolean canBalanceForest(List<Integer> treeHeights) {
        System.debug(treeHeights);
        if (isNonDecreasing(treeHeights)) {
            return true;
        }
        for (Integer i = 0; i < treeHeights.size(); i++) {
            for (Integer j = 0; j < treeHeights.size(); j++) {
                if (i == j) {
                    continue;
                }
                List<Integer> treeCopy = new List<Integer>(treeHeights);
                treeCopy[i] = treeHeights[j];
                treeCopy[j] = treeHeights[i];
                if (isNonDecreasing(treeCopy)) {
                    return true;
                }
            }
        }
        return false;
    }

    private Boolean isNonDecreasing(List<Integer> swapped) {
        for (Integer i = 1; i < swapped.size(); i++) {
            Integer current = swapped[i];
            Integer prev = swapped[i - 1];
            if (current < prev) {
                return false;
            }
        }
        return true;
    }
}