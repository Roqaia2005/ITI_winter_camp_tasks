void main() {
  //Task 2.1 - var is not dynamic
  var data = 10;
  print(data);

  // data = "hello"; this will cause a compile-time error

  dynamic data2 = 20;

  print(data2);
  data2 = "hello"; // this is allowed

  print(data2);

  //Task 2.2 - final vs const (compile-time vs runtime)

  const pi = 3.14159; // const cannot be changed in compile time

  final now = DateTime.now(); // assigned once at runtime

  print("pi= $pi, now= $now");

  // Task 2.3 - late initialization

  late String sessionId;

  // print(sessionId);compile-time error: LateInitializationError: Field 'sessionId' has not been initialized.

  sessionId = returnSessionId();

  print(sessionId);

  // Task 2.4 - Immutable configuration object

  const Map<String, String> config = {"env": "production", "region": "eg"};

  // config["env"] = "staging";

  // print(config);

  Map<String, String> newConfig = Map.from(config);

  newConfig["env"] = "staging";

  // Task 2.5 - Prefer specific types

  int age = 26;
  String name = "Ali";
  List<double> prices = [10.0, 20.5];
  print(age);
  print(name);
  print(prices);

  //Task 2.6 - const collections
  const List<int> prime = [2, 3, 5, 7, 11];

  print(prime);
  List<int> newPrime = List.from(prime);
  newPrime.add(13);

  print(newPrime);

  //Task 2.7 - final reference vs mutable object
  final List<int> nums = [1, 2, 3];
  print(nums);

  // nums = [4, 5, 6]; // compile-time error: A final variable can only be set once.

  nums.add(10);
  print(nums);
  nums.remove(10);
  print(nums);
  // Task 2.8 - late with nullable types
  late String? cacheValue;
  cacheValue = null;
  print(cacheValue);

  cacheValue = "ready";
  print(cacheValue);

//late is not the same as nullable, late means it will be initialized later before use while nullable means it can hold null value
}

String returnSessionId() { 
  return "ab123";
}
