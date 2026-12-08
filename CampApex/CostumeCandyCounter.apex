/*Do not change the name of the class or the method signature.*/

class Solution {
    public String getTopCandyCostume(List<TrickOrTreater> costumeList){
        Map<String, Double> candyCounter = new Map<String, Double>();

        for (TrickOrTreater costume : costumeList) {
            if (candyCounter.containsKey(costume.costumeName)) {
                candyCounter.put(costume.costumeName, candyCounter.get(costume.costumeName) + costume.candyCollected);
            } else {
                candyCounter.put(costume.costumeName, costume.candyCollected);
            }
        }

        String topCostumeName = null;
        Double mostCandies = 0;
        for (String name : candyCounter.keySet()) {
            if (topCostumeName == null || candyCounter.get(name) > mostCandies) {
                mostCandies = candyCounter.get(name);
                topCostumeName = name;
            }
        }

        return topCostumeName;
    }
}