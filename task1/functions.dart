void main() {
  //Task 6.1 - Write and test a named function

  print(sum(2, 3));
  print(subtract(10, 4));

  // Task 6.2 - Function expression stored in a variable

  var multiply = (int x, int y) => x * y;
  print(multiply(3, 4));

  // Task 6.3 - Arrow function

  int square(int x) => x * x;
  print(square(5));

  // Task 6.4 - First-class functions (passing a function as argument)

  // Use it with sum and with an anonymous (a,b)=>a-b.
  // Print both results.

  int calculate(int x, int y, int Function(int, int) operation) {
    return operation(x, y);
  }

  print(calculate(5, 3, sum));
  print(calculate(5, 3, (a, b) => a - b));

  // Task 6.5 - forEach callback

  List<int> nums = [1, 2, 3, 4];

  nums.forEach((n) {
    print("n=$n, sq=${n * n}");
  });

  //Task 6.6 - Return a function (closure)

  Function makeAdder(int base) {
    return (int x) => base + x;
  }

  var add10 = makeAdder(10);
  print(add10(5));

  // Task 6.7 - Currying style
  Function curryAdd(int a) {
    return (int b) => a + b;
  }

  var add5 = curryAdd(5);
  print(add5(7));

  // Task 6.8 - Small problem: validate password

  bool isStrongPassword(String s) {
    if (s.length < 8) return false;

    bool hasDigit = false;
    bool hasUppercase = false;

    for (int i = 0; i < s.length; i++) {
      String char = s[i];
      if (char.contains(RegExp(r'[0-9]'))) {
        hasDigit = true;
      }
      if (char.contains(RegExp(r'[A-Z]'))) {
        hasUppercase = true;
      }
    }

    return hasDigit && hasUppercase;
  }

  print(isStrongPassword("Password1")); // true
  print(isStrongPassword("pass")); // false
  print(isStrongPassword("password")); // false

  //Task 6.9 - Mini refactor: remove duplication

  void printIntAsString(String name, int value) {
    print("$name=${value.toString()}");
  }

  int a = 10;
  int b = 3;

  printIntAsString("a", a);
  printIntAsString("b", b);
  printIntAsString("a+b", a + b);
  printIntAsString("a-b", a - b);
}

int sum(int x, int y) {
  return x + y;
}

int subtract(int x, int y) {
  return x - y;
}
