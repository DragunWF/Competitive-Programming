/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    public Integer calculateEggnogServings(Integer milk, Integer cream, Integer eggs, Integer sugar) {
        List<Integer> servings = new List<Integer>();
        servings.add(milk / 2);
        servings.add(cream);
        servings.add(eggs / 3);
        servings.add((Integer)(sugar / 0.25));
        System.debug(servings);
        Integer minServings = 999999999;
        for (Integer num : servings) {
            if (num < minServings) {
                minServings = num;
            }
        }
        return minServings;
    }
}