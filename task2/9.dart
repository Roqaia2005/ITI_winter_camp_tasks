// 9.1

class Teacher {
  final String name;
  final List<Student> students = [];

  Teacher(this.name);

  void assignStudent(Student student) {
    if (!students.contains(student)) {
      students.add(student);
      student.assignTeacher(this);
    }
  }
}

class Student {
  final String name;
  final List<Teacher> teachers = [];

  Student(this.name);

  void assignTeacher(Teacher teacher) {
    if (!teachers.contains(teacher)) {
      teachers.add(teacher);
    }
  }
}


// 9.2 

class Engine {
  final String type;
  Engine(this.type);
}

class Car {
  final String model;
  final Engine engine;

  Car(this.model, this.engine);
}


// 9.3

class Heart {
  void beat() {
    print("Heart is beating");
  }
}

class Human {
  final Heart _heart;

  Human() : _heart = Heart();

  void beat() {
    _heart.beat();
  }
}


// 9.4 

class Book {
  final String title;
  Book(this.title);
}

class Library {
  final String name;
  final List<Book> books = [];

  Library(this.name);

  void addBook(Book book) {
    books.add(book);
  }

  void removeBook(Book book) {
    books.remove(book);
  }
}


// 9.5

class Player {
  final String name;
  Player(this.name);
}

class Team {
  final String name;
  final List<Player> players = [];

  Team(this.name);

  void addPlayer(Player player) {
    players.add(player);
  }

  void removePlayer(Player player) {
    players.remove(player);
  }
}


// 9.6 
class OrderItem {
  final String name;
  final double price;
  final int quantity;

  OrderItem(this.name, this.price, this.quantity);

  double subtotal() => price * quantity;
}

class Order {
  final List<OrderItem> _items = [];

  void addItem(String name, double price, int qty) {
    _items.add(OrderItem(name, price, qty));
  }

  double total() {
    return _items.fold(0, (sum, item) => sum + item.subtotal());
  }
}


// 9.7 

class NavigationSystem {
  void routeTo(String destination) {
    print("Routing to $destination");
  }
}

class CarWithNavigation {
  final NavigationSystem navigation;

  CarWithNavigation(this.navigation);

  void driveTo(String destination) {
    navigation.routeTo(destination);
  }
}


// 9.8 
abstract class PaymentGateway {
  void charge(double amount);
}

class FakeGateway implements PaymentGateway {
  @override
  void charge(double amount) {
    print("Charging \$${amount} (fake)");
  }
}

class PaymentService {
  final PaymentGateway gateway;

  PaymentService(this.gateway);

  void pay(double amount) {
    gateway.charge(amount);
  }
}


// 9.9 

class School {
  final String name;
  final List<Classroom> classrooms = [];

  School(this.name);

  void addClassroom(Classroom classroom) {
    classrooms.add(classroom);
  }
}

class Classroom {
  final String name;
  final List<Student> students = [];
  final List<Teacher> teachers = [];

  Classroom(this.name);

  void addStudent(Student student) {
    students.add(student);
  }

  void addTeacher(Teacher teacher) {
    teachers.add(teacher);
  }
}

// 9.10 

class Metadata {
  String author;
  Metadata(this.author);

  Metadata clone() => Metadata(author);
}

class Document {
  String title;
  Metadata metadata;

  Document(this.title, this.metadata);

  Document clone() {
    return Document(title, metadata.clone());
  }
}



void main() {
  // 9.1
  var t1 = Teacher("Mr. Ali");
  var s1 = Student("Khadija");
  t1.assignStudent(s1);
  print(t1.students.first.name);
  print(s1.teachers.first.name);

  // 9.2
  var engine = Engine("V8");
  var car1 = Car("BMW", engine);
  var car2 = Car("Audi", engine);
  print(car1.engine.type);
  print(car2.engine.type);

  // 9.3
  var human = Human();
  human.beat();

  // 9.4
  var lib1 = Library("Central");
  var lib2 = Library("City");
  var book = Book("Dart OOP");
  lib1.addBook(book);
  lib1.removeBook(book);
  lib2.addBook(book);
  print(lib2.books.first.title);

  // 9.5
  var player = Player("Ahmed");
  var team = Team("Red Team");
  team.addPlayer(player);
  team.removePlayer(player);
  print(player.name);

  // 9.6
  var order = Order();
  order.addItem("Pen", 5, 2);
  order.addItem("Notebook", 20, 1);
  print(order.total());

  // 9.7
  var carNav = CarWithNavigation(NavigationSystem());
  carNav.driveTo("Cairo");

  // 9.8
  var payment = PaymentService(FakeGateway());
  payment.pay(100);

  // 9.9
  var school = School("FCAI");
  var class1 = Classroom("IS-3");
  school.addClassroom(class1);
  class1.addStudent(Student("Roqaia"));
  class1.addTeacher(Teacher("Dr. Samir"));
  print(school.classrooms.first.name);

  // 9.10
  var doc1 = Document("Report", Metadata("Original Author"));
  var doc2 = doc1.clone();
  doc2.metadata.author = "New Author";
  print(doc1.metadata.author); 
  print(doc2.metadata.author);
}
