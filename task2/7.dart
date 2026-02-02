import 'dart:async';

//Task 7.1
abstract class Flyable {
  void fly();
}

class Bird implements Flyable {
  @override
  void fly() {
    print("Bird is flying!");
  }
}

class Airplane implements Flyable {
  @override
  void fly() {
    print("Airplane is taking off!");
  }
}

//Task 7.2
abstract class Readable {
  String read();
}

abstract class Writable {
  void write(String content);
}

class FileDocument implements Readable, Writable {
  String _content = "";

  @override
  String read() => _content;

  @override
  void write(String content) {
    _content = content;
  }
}

//Task 7.3
abstract class JsonSerializable {
  Map<String, dynamic> toJson();
}

class User implements JsonSerializable {
  String name;
  int age;

  User(this.name, this.age);

  @override
  Map<String, dynamic> toJson() => {'name': name, 'age': age};
}

class Product implements JsonSerializable, ComparableByPrice {
  String title;
  double price;

  Product(this.title, this.price);

  @override
  Map<String, dynamic> toJson() => {'title': title, 'price': price};
}

// 4 Task 7.4
abstract class ComparableByPrice {
  double get price;
}

void sortProductsByPrice(List<Product> products) {
  products.sort((a, b) => a.price.compareTo(b.price));
}

// Task 7.5
abstract class LoginProvider {
  void login();
}

abstract class LogoutProvider {
  void logout();
}

class AuthService implements LoginProvider, LogoutProvider {
  bool isLoggedIn = false;

  @override
  void login() {
    isLoggedIn = true;
    print("User logged in.");
  }

  @override
  void logout() {
    isLoggedIn = false;
    print("User logged out.");
  }
}

//Task 7.6
abstract class Playable {
  void play();
}

class Song implements Playable {
  @override
  void play() => print("Playing a song");
}

class Video implements Playable {
  @override
  void play() => print("Playing a video");
}

class Player {
  void playItem(Playable item) {
    item.play();
  }
}

// 7 Task 7.7
abstract class HasId {
  int get id;
}

class Userr implements HasId {
  @override
  int id;
  Userr(this.id);
}

class Order implements HasId {
  @override
  int id;
  Order(this.id);
}

class Invoice implements HasId {
  @override
  int id;
  Invoice(this.id);
}

T? findById<T extends HasId>(List<T> list, int id) {
  try {
    return list.firstWhere((item) => item.id == id);
  } catch (e) {
    return null;
  }
}

//Task 7.8
abstract class RetryPolicy {
  bool shouldRetry(int attempt, Object error);
}

class NeverRetry implements RetryPolicy {
  @override
  bool shouldRetry(int attempt, Object error) => false;
}

class MaxRetry implements RetryPolicy {
  final int maxAttempts;
  MaxRetry(this.maxAttempts);

  @override
  bool shouldRetry(int attempt, Object error) => attempt < maxAttempts;
}

void fakeRequest(RetryPolicy policy) {
  int attempt = 0;
  Object error = "Network error";

  while (policy.shouldRetry(attempt, error)) {
    attempt++;
    print("Retry attempt $attempt");
  }
}

//Task 7.9
abstract class Trackable {
  void trackEvent(String name, Map<String, dynamic> props);
}

class ConsoleTracker implements Trackable {
  @override
  void trackEvent(String name, Map<String, dynamic> props) {
    print("Event: $name, Props: $props");
  }
}

class CheckoutFlow {
  final Trackable tracker;
  CheckoutFlow(this.tracker);

  void checkout() {
    tracker.trackEvent("CheckoutStarted", {"cartSize": 3});
  }
}

//Task 7.10

abstract class Disposable {
  void dispose();
}

class TimerService implements Disposable {
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    print("Timer disposed");
  }
}

void main() {
  //7.1
  Flyable bird = Bird();
  Flyable airplane = Airplane();

  bird.fly();
  airplane.fly();

  //7.2
  FileDocument doc = FileDocument();
  doc.write("Hello World!");
  print(doc.read());

  //7.3
  var user = User("Roqaia", 21);
  var product = Product("Laptop", 12000);

  print(user.toJson());
  print(product.toJson());

  //7.4
  var products = [
    Product("Laptop", 1200),
    Product("Phone", 800),
    Product("Tablet", 500),
  ];

  sortProductsByPrice(products);
  products.forEach((p) => print("${p.title}: \$${p.price}"));

  //7.5
  var auth = AuthService();
  auth.login();
  auth.logout();

  //7.6
  var player = Player();
  player.playItem(Song());
  player.playItem(Video());
  //7.7

  var users = [Userr(1), Userr(2)];
  var orders = [Order(101), Order(102)];

  print(findById(users, 2)?.id);
  print(findById(orders, 105)?.id);

  //7.8
  fakeRequest(MaxRetry(3));
  fakeRequest(NeverRetry());

  //7.9
  var flow = CheckoutFlow(ConsoleTracker());
  flow.checkout();

  //7.10

  var service = TimerService();

  service.dispose();
}
