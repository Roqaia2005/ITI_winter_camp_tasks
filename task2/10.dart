
// 10.1 

enum OrderStatus { pending, approved, rejected, shipped, delivered }

String orderStatusLabel(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return "Pending";
    case OrderStatus.approved:
      return "Approved";
    case OrderStatus.rejected:
      return "Rejected";
    case OrderStatus.shipped:
      return "Shipped";
    case OrderStatus.delivered:
      return "Delivered";
  }
}


// 10.2

enum UserRole { admin, staff, customer }

bool canEditProducts(UserRole role) {
  return role == UserRole.admin || role == UserRole.staff;
}


// 10.3

enum TrafficLight { red, yellow, green }

TrafficLight nextLight(TrafficLight current) {
  switch (current) {
    case TrafficLight.red:
      return TrafficLight.green;
    case TrafficLight.green:
      return TrafficLight.yellow;
    case TrafficLight.yellow:
      return TrafficLight.red;
  }
}

// 10.4 
enum Currency { EGP, USD, EUR }

class Money {
  final double amount;
  final Currency currency;

  Money(this.amount, this.currency);

  String format() {
    return "$amount ${currency.name}";
  }
}


// 10.5 
enum HttpStatus { ok, notFound, serverError }

extension HttpStatusInfo on HttpStatus {
  int get code {
    switch (this) {
      case HttpStatus.ok:
        return 200;
      case HttpStatus.notFound:
        return 404;
      case HttpStatus.serverError:
        return 500;
    }
  }

  String get message {
    switch (this) {
      case HttpStatus.ok:
        return "OK";
      case HttpStatus.notFound:
        return "Not Found";
      case HttpStatus.serverError:
        return "Server Error";
    }
  }
}


// 10.6

enum DayOfWeek {
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday
}

bool isWeekend(DayOfWeek day) {
  return day == DayOfWeek.saturday || day == DayOfWeek.sunday;
}


// 10.7 

enum SortOrder { asc, desc }

List<int> sortNumbers(List<int> numbers, SortOrder order) {
  var result = List<int>.from(numbers);
  result.sort();
  if (order == SortOrder.desc) {
    result = result.reversed.toList();
  }
  return result;
}


// 10.8 

enum LogLevel { debug, info, warning, error }

class Logger {
  LogLevel currentLevel;

  Logger(this.currentLevel);

  void log(LogLevel level, String message) {
    if (level.index >= currentLevel.index) {
      print("[${level.name.toUpperCase()}] $message");
    }
  }
}


// 10.9

enum PaymentState { idle, loading, success, failure }

class PaymentProcess {
  PaymentState state = PaymentState.idle;

  void start() {
    state = PaymentState.loading;
    print(state);
  }

  void succeed() {
    state = PaymentState.success;
    print(state);
  }

  void fail() {
    state = PaymentState.failure;
    print(state);
  }
}


// 10.10 

enum Direction { up, down, left, right }

class Point {
  int x;
  int y;

  Point(this.x, this.y);

  void move(List<Direction> directions) {
    for (var dir in directions) {
      switch (dir) {
        case Direction.up:
          y++;
          break;
        case Direction.down:
          y--;
          break;
        case Direction.left:
          x--;
          break;
        case Direction.right:
          x++;
          break;
      }
    }
  }

  @override
  String toString() => "($x, $y)";
}


void main() {
  // 10.1
  print(orderStatusLabel(OrderStatus.shipped));

  // 10.2
  print(canEditProducts(UserRole.admin));
  print(canEditProducts(UserRole.customer));

  // 10.3
  var light = TrafficLight.red;
  for (int i = 0; i < 10; i++) {
    print(light);
    light = nextLight(light);
  }

  // 10.4
  var money = Money(1500, Currency.EGP);
  print(money.format());

  // 10.5
  for (var status in HttpStatus.values) {
    print("${status.code} - ${status.message}");
  }

  // 10.6
  for (var day in DayOfWeek.values) {
    print("${day.name}: ${isWeekend(day)}");
  }

  // 10.7
  print(sortNumbers([5, 2, 9, 1], SortOrder.asc));
  print(sortNumbers([5, 2, 9, 1], SortOrder.desc));

  // 10.8
  var logger = Logger(LogLevel.warning);
  logger.log(LogLevel.debug, "Debug message");
  logger.log(LogLevel.error, "Error occurred");

  // 10.9
  var payment = PaymentProcess();
  payment.start();
  payment.succeed();

  // 10.10
  var point = Point(0, 0);
  point.move([
    Direction.up,
    Direction.up,
    Direction.right,
    Direction.down
  ]);
  print(point);
}
