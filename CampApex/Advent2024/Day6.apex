/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    Integer calculateExtraCarts(List<Integer> chipsPerBelt, Integer cartCapacity, Integer currentCarts) {
        Integer totalChips = 0;
        for (Integer chips : chipsPerBelt) {
            totalChips += chips;
        }
        Integer totalCapacityNeeded = (Integer) Math.ceil(totalChips / (Double)cartCapacity);
        Integer extraCartsNeeded = totalCapacityNeeded - currentCarts;
        return extraCartsNeeded >= 0 ? extraCartsNeeded : 0;
    }
}