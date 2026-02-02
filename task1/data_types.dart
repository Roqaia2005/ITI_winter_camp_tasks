//1. Data Types and Null Safety

void main() {
  //Task 1.1 - Type inference sanity check
  int age = 26;
  double n = 10.5;
  String city = "Cairo";

  bool isAdmin = false;
  print("age= $age, n= $n, city= $city, isAdmin= $isAdmin");
  // Task 1.2 - From Object to concrete type (safe casting)

  Object value = "Dart";
  // TODO: print length safely
  if (value is String) {
    print("Length: ${value.length}");
  } else {
    print("Not a String");
  }

  //Task 1.3 - Nullable values and defaulting with ??

  String? nickName;
  print(nickName);

  print(nickName ?? "No Nickname");

  nickName = 'mo';

  print(nickName);

  print(nickName ?? "No Nickname");

  //Task 1.4 - Null-aware assignment ??=

  String? bio;
  // bio may be null here
  // TODO: use ??=
  bio ??= "No Bio";
  print(bio);

  // Task 1.5 - Null-aware access ?.

  String? title;

  title ??= null;
  print(title?.toUpperCase() ?? "NO TITLE");

  // Task 1.6 - Non-null assertion operator ! (use carefully)

  String? token;

  token = null;

  // token!.length; //Unhandled exception:
  // Null check operator used on a null value this will crash as token is null

  // token = "ABC";
  if (token != null) {
    print("Token length: ${token!.length}");
  }

  //no  need to use ! or check after initialization

  // Task 1.7 - num vs int vs double
  print(describeNumber(10)); // Integer: 10
  print(describeNumber(10.5)); // Double: 10.5

  // Task 1.8 - String operations

  String name = "       mohammed          ";
  String trimmed = name.trim();
  print(trimmed);
  print(trimmed.toUpperCase());
  if (trimmed.length >= 3) {
    print(trimmed.substring(0, 3));
  }
}

// Task 1.7 - num vs int vs double
String describeNumber(num number) {
  if (number is int) {
    return "Integer: $number";
  } else if (number is double) {
    return "Double: $number";
  } else {
    return "Unknown number type";
  }
}
