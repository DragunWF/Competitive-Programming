/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
  public Integer calculateExcess(Map<String, Integer> order) {
    Integer cups = 0;
    cups += order.get('Cupcakes') * 4;
    cups += order.get('3-Layered Cake') * 5;
    cups += order.get('Frosted Sugar Cookies') * 2;
    cups += order.get('Frosted Brownies');
    return cups >= 50 ? cups - 50 : 0;
  }
}