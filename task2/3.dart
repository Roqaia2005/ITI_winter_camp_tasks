// Task 3.1

class Wallet {
  double _balance = 0;

  double get balance => _balance;

  void addMoney(double amount) {
    _balance += amount;
  }

  void spendMoney(double amount) {
    if (amount <= balance) {
      _balance -= amount;
    } else {
      print("Insufficient funds");
    }
  }
}

// Task 3.2

class Password {
  String _value = '';

  String get value => _value;

  void set value(String value) {
    if (value.length >= 8 && value.contains(RegExp(r'\d'))) {
      _value = value;
    }
  }
}

// Task 3.3

class Thermostat {
  double _targetCelsius = 0;

  double get targetCelsius => _targetCelsius;

  void set targetCelsius(double value) {
    _targetCelsius = value.clamp(16, 30);
  }
}

//Task 3.4
class Person {
  int _age = 0;

  int get age => _age;

  void set age(int value) {
    if (value < 0) {
      print("Age cannot be negative");
    } else if (value < _age) {
      print("Age cannot decrease");
    } else {
      _age = value;
    }
  }
}

//Task 3.5
class BankAccount {
  double _balance = 0;
  List<String> _transactions = [];

  double get balance => _balance;

  void printStatement() {
    for (var transaction in _transactions) {
      print(transaction);
    }
  }
}

//Task 3.6
class Email {
  String _address = '';
  String get address => _address;
  Email(this._address);

  factory Email.parse(String raw) {
    if (raw.contains('@') && raw.contains('.')) {
      return Email(raw);
    } else {
      throw ArgumentError('Invalid email address');
    }
  }
}

//Task 3.7
class Square {
  final double _side;

  Square(this._side);

  double get side => _side;

  double get area => _side * _side;

  double get perimeter => 4 * _side;
}

//Task 3.9
class Grade {
  final int _score;

  Grade(this._score);

  String get letter => _score >= 90
      ? 'A'
      : _score >= 80
      ? 'B'
      : _score >= 70
      ? 'C'
      : _score >= 60
      ? 'D'
      : 'F';
}

//Task 3.10
class UserProfile {
  String _firstName = '';
  String _lastName = '';

  String get fullName => _firstName + ' ' + _lastName;

  void set fullName(String value) {
    _firstName = value.split(' ')[0];
    _lastName = value.split(' ')[1];
  }
}

//Task 3.11
class ReadOnlyList<T> {
  final List<T> _list;

  ReadOnlyList(this._list);

  int get length => _list.length;

  T operator [](int index) => _list[index];
}

//Task 3.12
class ApiResponse {
  final Map<String, dynamic> _data;

  ApiResponse(this._data);


  String getString(String key, {String defaultValue = ''}) {
    final value = _data[key];
    if (value is String) {
      return value;
    }
    return defaultValue;
  }


  int getInt(String key, {int defaultValue = 0}) {
    final value = _data[key];
    if (value is int) {
      return value;
    }
    return defaultValue;
  }
}


void main() {
  //3.1
  Wallet wallet = Wallet();
  wallet.addMoney(100);
  wallet.spendMoney(50);
  print(wallet.balance);
  //3.2
  Password password = Password();
  password.value = '12345678';
  print(password.value);
  //3.3
  Thermostat thermostat = Thermostat();
  thermostat.targetCelsius = 25;
  print(thermostat.targetCelsius);
  //3.4
  Person person = Person();
  person.age = 20;
  print(person.age);
  //3.5
  BankAccount account = BankAccount();
  account.printStatement();
  print(account.balance);
  //3.6
  Email email = Email('test@example.com');

  print(email.address);
  //3.7
  Square square = Square(10);

  print(square.side);
  //3.9
  Grade grade = Grade(85);
  print(grade.letter);

  //3.10
  UserProfile userProfile = UserProfile();
  userProfile.fullName = 'John Doe';
  print(userProfile.fullName);

  //3.11
  List<int> l = [1, 2, 3, 4];
  ReadOnlyList<int> list = ReadOnlyList<int>(l);
  print(list.length);
}
