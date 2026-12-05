/*Do not change the name of the class or the method signature.*/
 
public class CampApexSolution {
    public List<String> getTopFlavors(List<String> flavors, Integer k) {
        List<String> topFlavors = new List<String>();
 
        Map<String, Integer> counter = createCounter(flavors);
        List<Integer> counts = counter.values();
        List<String> flavorKeys = setToList(counter.keySet());
 
        counts.sort();
        counts = reverseList(counts);
        flavorKeys.sort();
 
        for (Integer i = 0; i < Math.min(k, counts.size()); i++) {
            for (String flavor : flavorKeys) {
                if (counter.get(flavor) == counts[i] && !topFlavors.contains(flavor)) {
                    topFlavors.add(flavor);
                    break;
                }
            }
        }
 
        return topFlavors;
    }

    private Map<String, Integer> createCounter(List<String> flavors) {
        Map<String, Integer> counter = new Map<String, Integer>();
        for (String flavor : flavors) {
            if (counter.containsKey(flavor)) {
                counter.put(flavor, counter.get(flavor) + 1);
            } else {
                counter.put(flavor, 1);
            }
        }
        return counter;
    }
 
    private List<Integer> reverseList(List<Integer> inputList) {
        List<Integer> output = new List<Integer>();
        for (Integer i = inputList.size() - 1; i >= 0; i--) {
            output.add(inputList[i]);
        }
        return output;
    }
 
    private List<String> setToList(Set<String> inputSet) {
        List<String> output = new List<String>();
        for (String item : inputSet) {
            output.add(item);
        }
        return output;
    }
} 