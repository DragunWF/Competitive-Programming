/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
    String checkFrostingFallsTemp(Integer temp) {
        return Math.mod(temp, 2) == 0 ? 'Safe - Falls Flowing!' : 'Warning - Falls May Freeze!';
    }
}