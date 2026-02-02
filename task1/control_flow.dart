void main() {
  // Task 5.1 - if/else ladder
  tempClassifier(35);
  tempClassifier(25);
  tempClassifier(10);

  // Task 5.2 - switch with default
  String role = "admin";

  switch (role) {
    case "admin":
      print("Full Access");
      break;
    case "user":
      print("Limited Access");

    default:
      print("Unknown Role");
      ;
  }

  // Task 5.3 - for loop: sum of range
  int sum = 0;
  for (int i = 1; i <= 100; i++) {
    sum += i;
  }
  print("Sum from 1 to 100 is: $sum");

  // Task 5.4 - while loop: input simulation

  int attempts = 0;
  while (attempts < 3) {
    print("Attempt ${attempts + 1}");
    attempts++;
  }
  print("Locked");

  // Task 5.5 - do-while: run at least once

  bool condition = false;

  do {
    print("This runs at least once");
  } while (condition);

  //Task 5.6 - break and continue

  List<int> nums = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  for (int n in nums) {
    if (n.isOdd) {
      continue;
    }
    if (n == 8) {
      break;
    }
    print(n);
  }
  // Task 5.7 - Nested loops: multiplication table

  for (int i = 1; i <= 10; i++) {
    String row = "";
    for (int j = 1; j <= 10; j++) {
      row += "${i * j}\t";
    }
    print(row);
  }
  //Task 5.8 - Guard clauses
  print(divide(10, 0));
  print(divide(10, 2));

//Task 5.9 - Small problem: FizzBuzz
  for (int i = 1; i <= 50; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print("FizzBuzz");
    } else if (i % 3 == 0) {
      print("Fizz");
    } else if (i % 5 == 0) {
      print("Buzz");
    } else {
      print(i);
    }
  }


}

void tempClassifier(int temperature) {
  if (temperature >= 30) {
    print("Hot");
  } else if (temperature >= 20) {
    print("Warm");
  } else {
    print("Cool");
  }
}

double? divide(int a, int b) {
  if (b == 0) {
    return null;
  }
  return a / b;
}
