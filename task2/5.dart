// Task 5.1

class Car {
  final String brand;
  final String model;

  Car(this.brand, this.model);

  @override
  String toString() => "Car: $brand $model";
}

class Tesla extends Car {
  final int batteryKwh;

  Tesla(String brand, String model, this.batteryKwh) : super(brand, model);

  @override
  String toString() =>
      "Tesla: brand=$brand, model=$model, battery=${batteryKwh}kWh";
}

// Task 5.2

class Account {
  double calculateFees() => 100.0;
}

class PremiumAccount extends Account {
  @override
  double calculateFees() => 40.0;
}

// Task 5.3

class Person {
  final String name;

  Person(this.name);
}

class Student extends Person {
  final String studentId;

  Student(String name, this.studentId) : super(name);
}

// Task 5.4

class Shape {
  void describe() {
    print("This is a shape");
  }
}

class Circle extends Shape {
  @override
  void describe() {
    print("This is a circle");
  }
}

class Rectangle extends Shape {
  @override
  void describe() {
    print("This is a rectangle");
  }
}

// Task 5.5

class Notification {
  void send() {
    print("Sending notification");
  }
}

class EmailNotification extends Notification {
  @override
  void send() {
    print("Sending email notification");
  }
}

class SmsNotification extends Notification {
  @override
  void send() {
    print("Sending SMS notification");
  }
}

// Task 5.6
class BaseController {
  void _log(String message) {
    print("LOG: $message");
  }
}

class HomeController extends BaseController {
  void doSomething() {
    _log("HomeController action");
  }
}

// Moving HomeController to another file will break access to _log()

// Task 5.7

class Song {
  final String title;
  final String artist;

  Song(this.title, this.artist);
}

class Playlist {
  final List<Song> songs = [];

  void addSong(Song song) {
    songs.add(song);
  }
}

class SmartPlaylist extends Playlist {
  List<Song> filterByArtist(String artist) {
    return songs.where((s) => s.artist == artist).toList();
  }
}

// Task 5.8

class User {
  final int id;
  final String name;

  User(this.id, this.name);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// Task 5.9

abstract class ScalableShape {
  ScalableShape scale(double factor);
}

class Square extends ScalableShape {
  final double side;
  Square(this.side);

  @override
  Square scale(double factor) => Square(side * factor);
}

class ScaledCircle extends ScalableShape {
  final double radius;
  ScaledCircle(this.radius);

  @override
  ScaledCircle scale(double factor) => ScaledCircle(radius * factor);
}

// Task 5.10

class Printer {
  void printValue(Object v) {
    if (v is int) {
      print("Printing int: $v");
    } else if (v is double) {
      print("Printing double: $v");
    } else if (v is String) {
      print("Printing string: $v");
    } else {
      print("Unsupported type");
    }
  }
}

void main() {
  // Task 5.1

  print("Task 5.1");
  var tesla = Tesla("Tesla", "Model 3", 75);
  print(tesla);
  print("");

  print("Task 5.2");
  Account acc1 = Account();
  Account acc2 = PremiumAccount();

  print(acc1.calculateFees());
  print(acc2.calculateFees());
  print("");

  // Task 5.3

  print("Task 5.3");
  var student = Student("Ali", "S123");
  print("Name: ${student.name}, ID: ${student.studentId}");
  print("");

  // Task 5.4

  print("Task 5.4");
  Shape s1 = Circle();
  Shape s2 = Rectangle();

  s1.describe();
  s2.describe();
  print("");

  // Task 5.5

  print("Task 5.5");
  List<Notification> notifications = [EmailNotification(), SmsNotification()];

  for (var n in notifications) {
    n.send();
  }
  print("");

  // Task 5.6

  print("Task 5.6");
  var controller = HomeController();
  controller.doSomething();
  print("");

  // Task 5.7
  print("Task 5.7");
  var playlist = SmartPlaylist();
  playlist.addSong(Song("Song 1", "Artist A"));
  playlist.addSong(Song("Song 2", "Artist B"));
  playlist.addSong(Song("Song 3", "Artist A"));

  var filtered = playlist.filterByArtist("Artist A");
  for (var song in filtered) {
    print("${song.title} - ${song.artist}");
  }
  print("");

  // Task 5.8
  print("Task 5.8");
  var u1 = User(1, "Ali");
  var u2 = User(1, "Sara");
  var u3 = User(2, "Omar");

  var users = <User>{u1, u2, u3};
  print(users.length);

  print(u1 == u2);
  print("");

  // Task 5.9
  print("Task 5.9");
  var square = Square(4);
  var bigSquare = square.scale(2);
  print("Original side: ${square.side}");
  print("Scaled side: ${bigSquare.side}");
  print("");

  // Task 5.10
  print("Task 5.10");
  var printer = Printer();
  printer.printValue(10);
  printer.printValue(3.14);
  printer.printValue("Hello Dart");
}
