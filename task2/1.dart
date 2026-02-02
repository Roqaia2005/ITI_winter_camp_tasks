import 'dart:math';
//1.1

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void describe() {
    print("Hello, my name is $name and I am $age years old.");
  }
}

//1.2
class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double area() {
    return width * height;
  }

  double perimeter() {
    return 2 * (width + height);
  }
}
//1.3

class BankAccount {
  String owner;
  double balance;

  BankAccount(this.owner, this.balance);

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print("Deposited: \$${amount}. New balance: \$${balance}");
    } else {
      print("Deposit amount must be positive.");
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= balance) {
      balance -= amount;
      print("Withdrew: \$${amount}. New balance: \$${balance}");
    } else if (amount > balance) {
      print("Insufficient funds for withdrawal.");
    } else {
      print("Withdrawal amount must be positive.");
    }
  }
}

// Task 1.4
class counter {
  int count = 0;

  void increment() {
    count++;
  }

  void decrement() {
    count--;
  }

  void reset() {
    count = 0;
  }

  int getCount() {
    return count;
  }
}

// Task 1.5
class Book {
  String title;
  String author;
  int pages;

  Book(this.title, this.author, this.pages);

  bool isLong() {
    return pages > 300;
  }
}

// Task 1.6
class Todo {
  int id;
  String title;
  bool isDone;

  Todo(this.id, this.title, this.isDone);

  void toggle() {
    isDone = !isDone;
  }
}

//Task 1.7
class Temperature {
  double celsius;
  Temperature(this.celsius);

  double toFahrenheit() {
    return (celsius * 9 / 5) + 32;
  }

  double toKelvin() {
    return celsius + 273.15;
  }
}

//Task 1.8
class Point2D {
  double x;
  double y;

  Point2D(this.x, this.y);

  double distanceTo(Point2D other) {
    return sqrt((other.x - x) * (other.x - x) + (other.y - y) * (other.y - y));
  }
}

//Task 1.9
class Logger {
  void log(String message) {
    DateTime timestamp = DateTime.now();
    print('[$timestamp] $message');
  }
}

// Task 1.10
class Product {
  String name;
  double price;
  double discountPercent;
  Product(this.name, this.price, this.discountPercent);

  double finalPrice() {
    return price - price * discountPercent / 100;
  }
}

void main() {
  //1.1
  Person person = Person("roqaia", 20);
  person.describe();
  Person anotherPerson = Person("mona", 25);
  anotherPerson.describe();
  Person thirdPerson = Person("abdelrahman", 30);
  thirdPerson.describe();
  //1.2
  Rectangle rectangle = Rectangle(5.0, 10.0);
  print("Area: ${rectangle.area()}");
  print("Perimeter: ${rectangle.perimeter()}");
  Rectangle anotherRectangle = Rectangle(3.5, 7.5);
  print("Area: ${anotherRectangle.area()}");
  print("Perimeter: ${anotherRectangle.perimeter()}");
  //1.3
  BankAccount account = BankAccount("roqaia", 1000.0);
  account.deposit(500.0);
  account.withdraw(200.0);
  account.withdraw(2000.0);

  //1.5
  Book book1 = Book("Book One", "Author A", 250);
  Book book2 = Book("Book Two", "Author B", 350);
  Book book3 = Book("Book Three", "Author C", 150);
  Book book4 = Book("Book Four", "Author D", 400);
  Book book5 = Book("Book Five", "Author E", 280);

  List<Book> books = [book1, book2, book3, book4, book5];
  List<Book> longBooks = books.where((book) => book.isLong()).toList();

  print("Long Books:");
  for (var book in longBooks) {
    print("${book.title} by ${book.author}, Pages: ${book.pages}");
  }
  //1.6
  List<Todo> todos = [
    Todo(1, "Buy groceries", false),
    Todo(2, "Walk the dog", false),
    Todo(3, "Read a book", false),
  ];
  todos[1].toggle();

  for (var todo in todos) {
    print("Todo ${todo.id}: ${todo.title}, Completed: ${todo.isDone}");
  }
  //1.7
  Temperature temp = Temperature(25.0);
  print("Celsius: ${temp.celsius}");
  print("Fahrenheit: ${temp.toFahrenheit()}");
  print("Kelvin: ${temp.toKelvin()}");
  //1.8
  Point2D pointA = Point2D(3.0, 4.0);
  Point2D pointB = Point2D(7.0, 1.0);
  print("Distance between point A and point B: ${pointA.distanceTo(pointB)}");
  //1.9
  Logger logger = Logger();
  logger.log('Application started');
  logger.log('User logged in');
  logger.log('Application finished');
  //1.10
  Product p = Product("laptop", 30000, 10);
  print(p.finalPrice());
}
