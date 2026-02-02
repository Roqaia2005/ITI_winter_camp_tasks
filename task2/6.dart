// Task 6.1
abstract class Shape {
  double area();
}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);

  @override
  double area() => 3.14 * radius * radius;
}

class Rectangle extends Shape {
  final double w, h;
  Rectangle(this.w, this.h);

  @override
  double area() => w * h;
}

double totalArea(List<Shape> shapes) {
  double sum = 0;
  for (var s in shapes) {
    sum += s.area();
  }
  return sum;
}

// Task 6.2
abstract class PaymentMethod {
  void pay(double amount);
}

class Cash extends PaymentMethod {
  @override
  void pay(double amount) {
    print("Cash payment: $amount");
  }
}

class CreditCard extends PaymentMethod {
  @override
  void pay(double amount) {
    print("Credit card payment: $amount");
  }
}

void renderPayments(List<PaymentMethod> methods) {
  for (var m in methods) {
    m.pay(100);
  }
}

// Task 6.3
abstract class Drawable {
  void draw();
}

class DrawableCircle implements Drawable {
  @override
  void draw() => print("Drawing circle");
}

class DrawableSquare implements Drawable {
  @override
  void draw() => print("Drawing square");
}

void drawSomething(Drawable d) {
  d.draw();
}

// Task 6.4
class Dog {
  void bark() => print("Dog barking");
}

class Cat {
  void meow() => print("Cat meowing");
}

// Task 6.5
abstract class Transport {
  void move();
}

class CarTransport extends Transport {
  @override
  void move() => print("Car driving");
}

class BoatTransport extends Transport {
  @override
  void move() => print("Boat sailing");
}

class PlaneTransport extends Transport {
  @override
  void move() => print("Plane flying");
}

// Task 6.6

abstract class CompareShape {
  double area();

  bool biggerThan(CompareShape other) {
    return area() > other.area();
  }
}

class SquareShape extends CompareShape {
  final double side;
  SquareShape(this.side);

  @override
  double area() => side * side;
}

// Task 6.7

abstract class Command {
  void execute();
}

class PrintCommand extends Command {
  final String something;
  PrintCommand(this.something);
  @override
  void execute() => print(something);
}

class SumCommand extends Command {
  final int a, b;
  SumCommand(this.a, this.b);

  @override
  void execute() => print("Sum = ${a + b}");
}

// Task 6.8

abstract class Animal {
  void eat();
}

class Cow extends Animal {
  @override
  void eat() => print("Cow eats grass");
}

class Lion extends Animal {
  @override
  void eat() => print("Lion eats meat");
}

void feedAll(List<Animal> animals) {
  for (var a in animals) {
    a.eat();
  }
}

// Task 6.9

abstract class Cache {
  void set(String key, String value);
  String? get(String key);
}

class MemoryCache implements Cache {
  final Map<String, String> _data = {};

  @override
  void set(String key, String value) {
    _data[key] = value;
  }

  @override
  String? get(String key) => _data[key];
}

class FakeSlowCache implements Cache {
  final Map<String, String> _data = {};

  @override
  void set(String key, String value) {
    print("Simulating slow set...");
    _data[key] = value;
  }

  @override
  String? get(String key) {
    print("Simulating slow get...");
    return _data[key];
  }
}

// Task 6.10

abstract class Logger {
  void log(String message);
}

class ConsoleLogger implements Logger {
  @override
  void log(String message) => print("LOG: $message");
}

class SilentLogger implements Logger {
  @override
  void log(String message) {}
}

class Service {
  final Logger logger;
  Service(this.logger);

  void run() {
    logger.log("Service running");
  }
}



void main() {
  // Task 6.1
  print("Task 6.1");
  print(totalArea([Circle(2), Rectangle(3, 4)]));
  print("");

  // Task 6.2
  print("Task 6.2");
  renderPayments([Cash(), CreditCard()]);
  print("");

  // Task 6.3
  print("Task 6.3");
  drawSomething(DrawableCircle());
  drawSomething(DrawableSquare());
  print("");

  // Task 6.4
  print("Task 6.4");
  List<Object> objs = [Dog(), Cat()];
  for (var o in objs) {
    if (o is Dog) o.bark();
    if (o is Cat) o.meow();
  }
  print("");

  // Task 6.5
  print("Task 6.5");
  List<Transport> transports = [
    CarTransport(),
    BoatTransport(),
    PlaneTransport(),
  ];
  for (var t in transports) {
    t.move();
  }
  print("");

  // Task 6.6
  print("Task 6.6");
  var s1 = SquareShape(4);
  var s2 = SquareShape(2);
  print(s1.biggerThan(s2));
  print("");

  // Task 6.7
  print("Task 6.7");
  List<Command> commands = [PrintCommand("Hello world"), SumCommand(3, 5)];
  for (var c in commands) {
    c.execute();
  }
  print("");

  // Task 6.8
  print("Task 6.8");
  feedAll([Cow(), Lion()]);
  print("");

  // Task 6.9
  print("Task 6.9");
  Cache cache = FakeSlowCache(); 
  cache.set("a", "123");
  print(cache.get("a"));
  print("");

  // Task 6.10
  print("Task 6.10");
  var service1 = Service(ConsoleLogger());
  var service2 = Service(SilentLogger());
  service1.run();
  service2.run();
}
