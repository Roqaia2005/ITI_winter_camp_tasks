void main() {
  //Task 7.1 - Positional parameters
  int subtract(int x, int y) {
    return x - y;
  }

  print(subtract(10, 4));

  //Task 7.2 - Optional positional parameter
  String greet(String name, [String? title]) {
    title ??= "Friend";
    return "Hello $title $name";
  }

  print(greet("Omar"));
  print(greet("Omar", "Mr."));

  // Task 7.3 - Named parameters with defaults

  String buildProfile({
    required String name,
    int age = 18,
    String country = "US",
  }) {
    return "Name: $name, Age: $age, Country: $country";
  }

  print(buildProfile(name: "Roqaia"));
  print(buildProfile(name: "Roqaia", age: 21, country: "EG"));

  //Task 7.4 - Validation with named parameters

  String login({String? email, String? phone}) {
    if (email == null && phone == null) {
      return "Error: provide email or phone";
    } else {
      return "Logging in...";
    }
  }

  print(login());
  print(login(email: "roqaia@email.com"));
  print(login(phone: "01012345678"));
  print(login(email: "roqaia@email.com", phone: "01012345678"));

  String formatTitle(String title, {required String name, int year = 2026}) {
    return "$title: $name ($year)";
  }

  print(formatTitle("Engineer", name: "Ali"));
  print(formatTitle("Doctor", name: "Mona", year: 2022));

  //Task 7.6 - Optional named parameter and null safety

  String formatUser({required String name, String? bio}) {
    return "name=$name, bio=${bio ?? "EMPTY"}";
  }

  print(formatUser(name: "Roqaia"));
  print(formatUser(name: "Roqaia", bio: "mobile developer"));

  //Task 7.7 - Callback parameter with a named argument

  void runTask(String label, {required void Function() action}) {
    print("Start $label");
    action();
    print("End $label");
  }

  runTask(
    "Sample Task",
    action: () {
      print("Working...");
    },
  );
  //Task 7.8 - Small problem: list formatter
  void joinWithSeparator(List<String> items, {String sep = " , "}) {
    String res = "";
    for (int i = 0; i < items.length; i++) {
      if (i == items.length - 1) {
        sep = "";
      }
      items[i] = items[i] + sep;
      res += items[i];
    }
    print(res);
  }

  List<String> fruits = ["Apple", "Banana", "Orange"];
  joinWithSeparator(fruits);
  joinWithSeparator(fruits, sep: " | ");
}
