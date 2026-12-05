/*Do not change the name of the class or the method signature.*/

public class CampApexSolution {
  public Boolean isPalindrome(String input) {
    String reverseStr = '';
    String filteredStr = '';

    System.debug('before the first loop');

    for (Integer i = 0; i < input.length(); i++) {
      String character = input.substring(i, i + 1);
      if (isLetter(character)) {
        filteredStr += character;
      }
    }
    

    for (Integer i = filteredStr.length() - 1; i >= 0; i--) {
      reverseStr += filteredStr.substring(i, i + 1);
    }
    
    System.debug(filteredStr);
    System.debug(reverseStr);

    return reverseStr == filteredStr;
  }

  private Boolean isLetter(String character) {
    List<String> letters = new List<String>{
      'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j',
      'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't',
      'u', 'v', 'w', 'x', 'y', 'z'
    };
    return letters.contains(character.toLowerCase());
  }
}