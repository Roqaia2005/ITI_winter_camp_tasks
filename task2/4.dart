// Task 4.1
abstract class Shape {
  double area();
}

class CircleShape extends Shape {
  final double radius;
  CircleShape(this.radius);

  @override
  double area() => 3.14 * radius * radius;
}

class RectShape extends Shape {
  final double width, height;
  RectShape(this.width, this.height);

  @override
  double area() => width * height;
}

// Task 4.2

abstract class PaymentMethod {
  void pay(double amount);
}

class Cash extends PaymentMethod {
  @override
  void pay(double amount) {
    print("Paid \$${amount} in cash");
  }
}

class CreditCard extends PaymentMethod {
  final String maskedCardNumber;
  final double limit;

  CreditCard(this.maskedCardNumber, this.limit);

  @override
  void pay(double amount) {
    if (amount > limit) {
      print("Payment rejected: limit exceeded");
    } else {
      print("Paid \$${amount} using card $maskedCardNumber");
    }
  }
}

// Task 4.3

abstract class Storage {
  void save(String key, String value);
  String? read(String key);
}

class MemoryStorage extends Storage {
  final Map<String, String> _data = {};

  @override
  void save(String key, String value) {
    _data[key] = value;
  }

  @override
  String? read(String key) => _data[key];
}

// Task 4.4

abstract class Animal {
  void speak();
}

class Dog extends Animal {
  @override
  void speak() => print("Dog: Woof!");
}

class Cat extends Animal {
  @override
  void speak() => print("Cat: Meow!");
}

void makeItSpeak(Animal a) {
  a.speak();
}

// Task 4.5

abstract class Employee {
  double get salary;
  void work();
}

class Developer extends Employee {
  @override
  double get salary => 8000;

  @override
  void work() => print("Developer writes code");
}

class Designer extends Employee {
  @override
  double get salary => 6000;

  @override
  void work() => print("Designer creates UI");
}

// Task 4.6

abstract class Validator<T> {
  bool isValid(T value);
}

class EmailValidator extends Validator<String> {
  @override
  bool isValid(String value) => value.contains("@");
}

class PasswordValidator extends Validator<String> {
  @override
  bool isValid(String value) => value.length >= 8;
}

// Task 4.7

abstract class GameCharacter {
  void attack();
  void defend();
}

class Warrior extends GameCharacter {
  @override
  void attack() => print("Warrior attacks with sword");

  @override
  void defend() => print("Warrior blocks with shield");
}

class Mage extends GameCharacter {
  @override
  void attack() => print("Mage casts spell");

  @override
  void defend() => print("Mage uses magic barrier");
}

// Task 4.8

abstract class Vehicle {
  final int maxSpeed;
  Vehicle(this.maxSpeed);

  String fuelType();
}

class CarVehicle extends Vehicle {
  CarVehicle(int speed) : super(speed);

  @override
  String fuelType() => "petrol";
}

class BikeVehicle extends Vehicle {
  BikeVehicle(int speed) : super(speed);

  @override
  String fuelType() => "human";
}

// Task 4.9

abstract class Serializable {
  Map<String, dynamic> toJson();
}

class User extends Serializable {
  final String name;
  final int age;

  User(this.name, this.age);

  @override
  Map<String, dynamic> toJson() => {"name": name, "age": age};
}

// Task 4.10

abstract class Repository<T> {
  void add(T item);
  List<T> all();
}

class InMemoryRepository<T> extends Repository<T> {
  final List<T> _items = [];

  @override
  void add(T item) {
    _items.add(item);
  }

  @override
  List<T> all() => _items;
}
