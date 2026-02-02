// 11.1
class IdGenerator {
  static int _counter = 0;

  static int nextId() {
    return ++_counter;
  }
}

class User {
  final int id;
  final String name;

  User(this.name) : id = IdGenerator.nextId();
}

// 11.2

class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  Point move(int dx, int dy) {
    return Point(x + dx, y + dy);
  }

  @override
  String toString() => "($x, $y)";
}

// 11.3

class UserSettings {
  final String language;
  final String theme;
  final bool notificationsEnabled;

  const UserSettings({
    required this.language,
    required this.theme,
    required this.notificationsEnabled,
  });

  UserSettings copyWith({
    String? language,
    String? theme,
    bool? notificationsEnabled,
  }) {
    return UserSettings(
      language: language ?? this.language,
      theme: theme ?? this.theme,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

// 11.4
class InvalidOperationException implements Exception {
  final String message;
  InvalidOperationException(this.message);
}

class BankAccount {
  double balance;

  BankAccount(this.balance);

  void withdraw(double amount) {
    if (amount > balance) {
      throw InvalidOperationException("Insufficient funds");
    }
    balance -= amount;
  }
}

// 11.5
class Box<T> {
  T? _item;

  void setItem(T item) {
    _item = item;
  }

  T getItem() {
    return _item as T;
  }
}

// 11.6
T maxBy<T extends num>(List<T> values) {
  T max = values.first;
  for (var v in values) {
    if (v > max) {
      max = v;
    }
  }
  return max;
}

// 11.7
enum DiscountType { none, percentage }

class CartItem {
  final String name;
  final double price;
  final int quantity;

  CartItem(this.name, this.price, this.quantity);

  double subtotal() => price * quantity;
}

class Cart {
  final List<CartItem> _items = [];
  DiscountType discountType = DiscountType.none;
  double discountValue = 0;

  void addItem(CartItem item) {
    _items.add(item);
  }

  void removeItem(CartItem item) {
    _items.remove(item);
  }

  double total() {
    double sum = _items.fold(0, (t, i) => t + i.subtotal());

    if (discountType == DiscountType.percentage) {
      sum -= sum * discountValue;
    }
    return sum;
  }
}

// 11.8
abstract class Result<T> {}

class Success<T> extends Result<T> {
  final T data;
  Success(this.data);
}

class Failure<T> extends Result<T> {
  final String error;
  Failure(this.error);
}

void printResult(Result result) {
  if (result is Success) {
    print("Success: ${result.data}");
  } else if (result is Failure) {
    print("Failure: ${result.error}");
  }
}

// 11.9
extension EmailValidator on String {
  bool isEmailLike() {
    return contains("@") && contains(".");
  }
}

class Validator {
  bool validateEmail(String email) {
    return email.isEmailLike();
  }
}

// 11.10 Manual test cases
// Chosen task: 11.4 (BankAccount.withdraw)
//
// Test Case 1:
// Input: balance = 100, withdraw(50)
// Expected Output: balance becomes 50, no exception
//
// Test Case 2:
// Input: balance = 100, withdraw(100)
// Expected Output: balance becomes 0, no exception
//
// Test Case 3:
// Input: balance = 100, withdraw(150)
// Expected Output: InvalidOperationException thrown
//
// Test Case 4:
// Input: balance = 0, withdraw(1)
// Expected Output: InvalidOperationException thrown
//
// Test Case 5 (edge case):
// Input: balance = 100, withdraw(0)
// Expected Output: balance remains 100, no exception

void main() {
  // 11.1
  var u1 = User("Khadija");
  var u2 = User("Roqaia");
  print(u1.id);
  print(u2.id);

  // 11.2
  var p1 = Point(0, 0);
  var p2 = p1.move(3, 4);
  print(p1);
  print(p2);

  // 11.3
  var settings = UserSettings(
    language: "en",
    theme: "light",
    notificationsEnabled: true,
  );
  var newSettings = settings.copyWith(theme: "dark");
  print(newSettings.theme);

  // 11.4
  var account = BankAccount(100);
  try {
    account.withdraw(200);
  } catch (e) {
    print(e);
  }

  // 11.5
  var intBox = Box<int>();
  intBox.setItem(10);
  print(intBox.getItem());

  var strBox = Box<String>();
  strBox.setItem("Hello");
  print(strBox.getItem());

  // 11.6
  print(maxBy([1, 5, 3]));
  print(maxBy([2.5, 4.1, 3.3]));

  // 11.7
  var cart = Cart();
  cart.addItem(CartItem("Pen", 5, 2));
  cart.addItem(CartItem("Book", 20, 1));
  cart.discountType = DiscountType.percentage;
  cart.discountValue = 0.1;
  print(cart.total());

  // 11.8
  printResult(Success<int>(42));
  printResult(Failure<String>("Network error"));

  // 11.9
  var validator = Validator();
  print(validator.validateEmail("test@mail.com"));
  print(validator.validateEmail("invalidEmail"));
}
