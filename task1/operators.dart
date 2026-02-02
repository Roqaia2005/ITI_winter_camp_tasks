void main() {
  // Task 4.1 - Arithmetic and integer division
  int a = 10;
  int b = 3;
  print(a + b);
  print(a - b);
  print(a * b);
  print(a / b); // division always returns double
  print(a ~/ b); // integer division
  print(a % b); // modulus
  //the difference between / and ~/ is that / returns a double result while ~/ returns an integer result by truncating the decimal part
  // Task 4.2 - Compound assignment

  int score = 10;
  score += 5; // score = score + 5
  print(score);
  score -= 2; // score = score - 2
  print(score);
  score *= 3; // score = score * 3
  print(score);
  score ~/= 4; // score = score ~/ 4
  print(score);

  // Task 4.3 - Comparison and logical operators

  bool hasAccount = true;
  bool hasPaid = false;
  print(hasAccount && hasPaid); // logical AND true and false =false
  print(hasAccount || hasPaid); // logical OR true or false=true
  print(!hasPaid); // logical NOT  not false=true
  // Task 4.4 - Ternary operator
  ternaryOperatorUsingEx(17);
  ternaryOperatorUsingEx(26);

  // Task 4.5 - Null-aware chain
  Map<String, dynamic>? user = {"name": "Ahmed", "age": 30};

  print(user["name"]?.toUpperCase() ?? "NO USER");
  // Task 4.6 - Type test: is / is!
  checkType("hi");
  checkType(10);
  checkType(10.5);
// Task 4.7 - Spread operator ...

  List<int> x = [1, 2, 3];
  List<int> y = [4, 5, 6];

  List<int> c = [...x, ...y]; 
  print(c);
// Task 4.8 - Null-aware spread ...?
  List<int>? maybeNums = null;
  List<int> allNums = [0, ...?maybeNums, 1];
  print(allNums);

  maybeNums = [7, 8];

  allNums = [0, ...?maybeNums, 1];
  print(allNums);
}

String ternaryOperatorUsingEx(int age) {
  return age >= 18 ? "Adult" : "Minor";
}

void checkType(dynamic value) {
  if (value is String) {
    print("String:${value.length}");
  } else if (value is int) {
    print("Int:${value + 1}");
  } else {
    print("Other");
  }
}
