import 'dart:math';
// Task 2.1

class Car {
  String brand;
  String model;
  int year;
  bool isElectric;

  Car(this.brand, this.model, this.year) : isElectric = false;

  Car.electric(this.brand, this.model, this.year) : isElectric = true;

  void displayInfo() {
    print('Brand: $brand, Model: $model, Year: $year, Electric: $isElectric');
  }
}

// Task 2.2
class User {
  int id;
  String? email;
  User({required this.id, this.email});
}

//Task 2.3
class Circle {
  double radius;
  Circle(this.radius);
  factory Circle.fromDiameter(double d) {
    return Circle(d / 2);
  }

  void displayInfo() {
    print('Radius: $radius');
  }
}

// Task 2.4
class OrderItem {
  String name;
  double unitPrice;
  int quantity;
  double total;
  OrderItem(this.name, this.unitPrice, this.quantity)
    : total = unitPrice * quantity;
}

// Task 2.5
class ColorRGB {
  int r;
  int g;
  int b;

  ColorRGB(this.r, this.g, this.b) {
    if (!_isValid(r) || !_isValid(g) || !_isValid(b)) {
      throw ArgumentError('RGB values must be between 0 and 255');
    }
  }

  bool _isValid(int value) {
    return value >= 0 && value <= 255;
  }

  void display() {
    print('ColorRGB(r: $r, g: $g, b: $b)');
  }
}

// Task 2.6
class Session {
  String sessionId;

  Session({String? sessionId}) : sessionId = sessionId ?? _generateRandomId();

  static String _generateRandomId() {
    final random = Random();
    return random.nextInt(1000000).toString();
  }

  void display() {
    print('Session ID: $sessionId');
  }
}

// Task 2.7
class Money {
  final double amount;
  final String currency;
  const Money(this.amount, this.currency);
}

// Task 2.8

class Student {
  String name;
  List<int> grades;
  Student(this.name, this.grades);
  Student.empty(this.name) : grades = [];
}

//Task 2.9
class DateRange {
  DateTime start;
  DateTime end;

  DateRange(this.start, this.end) {
    if (end.isBefore(start)) {
      throw ArgumentError('End date cannot be before start date');
    }
  }

  void display() {
    print('Start: $start');
    print('End:   $end');
  }
}

// Task 2.10
class Config {
  static final Config _instance = Config._();

  String baseUrl;
  String apiKey;


  Config._() : baseUrl = '', apiKey = '';


  factory Config() {
    return _instance;
  }
}

void main() {
  //2.1
  Car car = Car("mercedes", 'etc', 2005);
  car.displayInfo();
  //2.3
  Circle c = Circle(5);
  Circle c1 = Circle.fromDiameter(10);
  c.displayInfo();
  c1.displayInfo();
  //2.4
  OrderItem o1 = OrderItem("item1", 7000, 2);
  print(o1.total);
  OrderItem o2 = OrderItem("item2", 4000, 3);
  print(o2.total);
  OrderItem o3 = OrderItem("item3", 500, 1);
  print(o3.total);

  //2.5
  ColorRGB color = ColorRGB(0, 128, 256);
  print(color);
  //2.6
  Session s = Session();
  print(s.sessionId);
  //2.7
  const Money m1 = Money(100, 'USD');
  const Money m2 = Money(100, 'USD');

  print(m1 == m2);
  //2.10
  Config con = Config();
  Config con2 = Config();

  con.baseUrl = 'https://api.example.com';
  con.apiKey = 'SECRET_KEY';

  print(identical(con, con2));
  print(con2.baseUrl);
}
