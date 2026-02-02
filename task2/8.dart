
// 8.1 

mixin Timestamped {
  final DateTime createdAt = DateTime.now();

  int ageInSeconds() {
    return DateTime.now().difference(createdAt).inSeconds;
  }
}

class Note with Timestamped {
  final String text;
  Note(this.text);
}


// 8.2 

mixin Loggable {
  void log(String message) {
    print("[LOG] $message");
  }
}

class ApiService with Loggable {
  void fetchData() {
    log("Fetching data from API...");
  }
}

// 8.3 

mixin Swimmable {
  void swim() {
    print("Swimming...");
  }
}

class Duck with Swimmable {}
class Fish with Swimmable {}


// 8.4 

mixin CanValidate {
  bool validate();
}

class SignUpForm with CanValidate {
  String email;
  String password;

  SignUpForm(this.email, this.password);

  @override
  bool validate() {
    return email.contains("@") && password.length >= 6;
  }
}

// 8.5

mixin Cacheable {
  final Map<String, dynamic> _cache = {};

  void putCache(String key, dynamic value) {
    _cache[key] = value;
  }

  dynamic getCache(String key) {
    return _cache[key];
  }
}

class WeatherRepository with Cacheable {
  void saveWeather(String city, String weather) {
    putCache(city, weather);
  }

  String? getWeather(String city) {
    return getCache(city);
  }
}

// 8.6 

abstract class HasFields {
  Map<String, dynamic> get fields;
}

mixin SerializableMixin on HasFields {
  Map<String, dynamic> toJson() {
    return fields;
  }
}

class Product extends HasFields with SerializableMixin {
  final int id;
  final String name;

  Product(this.id, this.name);

  @override
  Map<String, dynamic> get fields => {
        "id": id,
        "name": name,
      };
}

// 8.7 

mixin Printable {
  void printData() {
    print("Printing data...");
  }
}

mixin Exportable {
  void exportData() {
    print("Exporting data...");
  }
}

class Report with Printable, Exportable {}


// 8.8

mixin EquatableById {
  int get id;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquatableById && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

class User with EquatableById {
  @override
  final int id;
  User(this.id);
}

class Order with EquatableById {
  @override
  final int id;
  Order(this.id);
}

// 8.9 

mixin NotNullChecker {
  T requireNotNull<T>(T? value, String name) {
    if (value == null) {
      throw Exception("$name must not be null");
    }
    return value;
  }
}

class Profile with NotNullChecker {
  String? username;

  void updateUsername(String? newName) {
    username = requireNotNull(newName, "username");
  }
}

// 8.10 

mixin RateLimited {
  final int maxCallsPerSecond = 2;
  final List<DateTime> _calls = [];

  void call() {
    final now = DateTime.now();
    _calls.removeWhere(
        (time) => now.difference(time).inSeconds >= 1);

    if (_calls.length >= maxCallsPerSecond) {
      print("Rate limit exceeded");
      return;
    }

    _calls.add(now);
    print("Call executed at $now");
  }
}

class ApiClient with RateLimited {}


void main() {
  // 8.1
  var note = Note("Learn mixins");
  print(note.ageInSeconds());

  // 8.2
  var api = ApiService();
  api.fetchData();

  // 8.3
  Duck().swim();
  Fish().swim();

  // 8.4
  var form = SignUpForm("test@mail.com", "123456");
  print(form.validate());

  // 8.5
  var repo = WeatherRepository();
  repo.saveWeather("Cairo", "Sunny");
  print(repo.getWeather("Cairo"));

  // 8.6
  var product = Product(1, "Laptop");
  print(product.toJson());

  // 8.7
  var report = Report();
  report.printData();
  report.exportData();

  // 8.8
  print(User(1) == User(1)); 
  print(Order(2) == Order(3)); 

  // 8.9
  var profile = Profile();
  profile.updateUsername("Khadija");
  print(profile.username);

  // 8.10
  var client = ApiClient();
  client.call();
  client.call();
  client.call(); 
}
