import 'dart:math';

//from task 8.1 to task 8.4

class User {
  final String name;
  final int age;
  User(this.name, this.age);
  bool isAdult() {
    return age >= 18;
  }

  User.guest() : name = "Guest", age = 0;

  factory User.fromBirthYear({required String name, required int birthYear}) {
    int currentYear = DateTime.now().year;
    int age = currentYear - birthYear;
    return User(name, age);
  }

  // Write:- A top-level factory function createUser(String name, int age) that returns User- A factory constructor User.fromMap(Map<String,dynamic> json)
  // Then create a user using both approaches and print them.
  factory User.fromMap(Map<String, dynamic> json) {
    return User(json['name'] as String, json['age'] as int);
  }

  factory User.createUser(String name, int age) {
    return User(name, age);
  }
}
// Task 8.5 - Encapsulation (private field)

class BankAccount {
  double _balance;
  BankAccount(this._balance) {
    _balance = 0;
  }

  get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
    }
  }
}

// Task 8.6 - Inheritance

class Animal {
  void speak() {
    print("...");
  }
}

class Dog extends Animal {
  @override
  void speak() {
    print("Woof!");
  }
}

class Cat extends Animal {
  @override
  void speak() {
    print("Meow!");
  }
}

//Task 8.7 - Mixin

mixin Logger {
  void logg(String message) {
    print("[LOG] $message");
  }
}

class Service with Logger {
  void doSomething() {
    logg("this class is using logger mixin");
  }
}

//Task 8.8 - Small problem: immutable value object

class Point {
  final double x;
  final double y;

  const Point(this.x, this.y);

  double distanceToOrigin() {
    return sqrt(x * x + y * y);
  }
}

void main() {
  User user = User("mona", 17);
  print("Name: ${user.name}, Age: ${user.age}");
  User user2 = User("ali", 26);
  print("Name: ${user2.name}, Age: ${user2.age}");

  print(user.isAdult());
  print(user2.isAdult());

  User guestUser = User.guest();
  print("Name: ${guestUser.name}, Age: ${guestUser.age}");

  User userFromBirthYear = User.fromBirthYear(name: "Sara", birthYear: 1995);
  print("Name: ${userFromBirthYear.name}, Age: ${userFromBirthYear.age}");

  BankAccount account = BankAccount(100);
  account.deposit(50);
  print("Balance after deposit: ${account.balance}");
  account.withdraw(30);
  print("Balance after withdrawal: ${account.balance}");

  List<Animal> animals = [Dog(), Cat(), Animal()];
  for (var animal in animals) {
    animal.speak();
  }

  Service service = Service();
  service.doSomething();
  Point p = Point(3, 4);
  print("Distance to origin: ${p.distanceToOrigin()}");

  //
  //Task 8.9 - Factory function vs factory constructor
  User userFromFactoryFunction = User.createUser("John", 30);
  print(
    "Name: ${userFromFactoryFunction.name}, Age: ${userFromFactoryFunction.age}",
  );

  Map<String, dynamic> userMap = {'name': 'Jane', 'age': 25};
  User userFromFactoryConstructor = User.fromMap(userMap);
  print(
    "Name: ${userFromFactoryConstructor.name}, Age: ${userFromFactoryConstructor.age}",
  );
}
