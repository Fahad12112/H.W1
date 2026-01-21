
void main() {
print (swapNumber(1));
print (checkLetters("abcdefghijklmNOPQRSTUVWXYZ" ));
countLetters("mississippi");
countLettersList("espresso");

}

int swapNumber (int number) {
if (number == 0) {
  return 1 ;
} else if (number == 1) {
  return 0 ;
} else {
  return -1 ;
}
}

bool checkLetters(String srt) {
  
  String removeSpace = srt.replaceAll(" ", "").toLowerCase();
  
 
  Set<String> L1 = {};
  
  
  for (int i = 0; i < removeSpace.length; i++) {
    String char = removeSpace[i];
    if (char.codeUnitAt(0) >= 97 && char.codeUnitAt(0) <= 122) {
      L1.add(char);
    }
  }
  
  return L1.length == 26;
}

void countLetters(String str) {
  Map<String, int> map = {};
  
  String lowerStr = str.toLowerCase();
  
  for (int i = 0; i < lowerStr.length; i++) {
    String char = lowerStr[i];
    
    if (char.codeUnitAt(0) >= 97 && char.codeUnitAt(0) <= 122) {
      if (map.containsKey(char)) {
        map[char] = map[char]! + 1;
      } else {
        map[char] = 1;
      }
    }
  }
  
  print(map);
}

void countLettersList(String str) {
  List<int> list = List.filled(26, 0);
  
  String lowerStr = str.toLowerCase();
  
  for (int i = 0; i < lowerStr.length; i++) {
    int charCode = lowerStr.codeUnitAt(i);
    
    if (charCode >= 97 && charCode <= 122) {
      int index = charCode - 97; 
      list[index]++;
    }
  }
  
  for (int i = 0; i < 26; i++) {
    if (list[i] > 0) {
      String letter = String.fromCharCode(i + 97);
      print('$letter: ${list[i]}');
    }
  }
}