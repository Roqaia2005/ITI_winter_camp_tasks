void main() {
  // Task 3.1 - List CRUD practice

  List<int> nums = [1, 2, 2, 3];

  nums.add(10);

  nums.insert(1, 99);

  nums[nums.length - 1] = 77;

  nums.remove(2);

  print(nums);

  // Task 3.2 - Map updates and safe reads

  Map<String, dynamic> user = {"name": "roqaia", "age": 20, "isActive": true};

  print(user["name"]);
  user["age"] = user["age"] + 1;

  user.putIfAbsent("country", () => "EG");
  print(user);

  //Task 3.3 - Set for uniqueness

  List<int> numbers = [1, 1, 2, 3, 4, 5, 6, 4, 3, 1, 2, 10, 8, 5];
  print(numbers);

  numbers = numbers.toSet().toList();
  numbers.sort();

  print(numbers);

  // Task 3.4 - where + map

  List<int> nums2 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  List<int> evenSquares = nums2
      .where((n) => n.isEven)
      .map((n) => n * n)
      .toList();

  print(evenSquares);

  // Task 3.5 - reduce and fold

  List<int> nums3 = [2, 4, 6];

  int sum = nums3.reduce((x, y) => x + y);
  print(sum);

  int product = nums3.fold(1, (x, y) => x * y);
  print(product);

  //Task 3.6 - Build an index (Map) from a List

  List<String> names = ["Ali", "Omar", "Mona"];

  Map<String, int> namesLength = {for (String name in names) name: name.length};

  print(namesLength);

  // Task 3.7 - Nested collections

  List<Map<String, dynamic>> producuts = [
    {"id": 1, "title": "milk", "price": 20},
    {"id": 2, "title": "cheese", "price": 130},
    {"id": 3, "title": "bread", "price": 50},
  ];

  List<String> titles = [];
  for (var product in producuts) {
    titles.add(product['title']);
  }

  print(titles);

  for (var product in producuts) {
    if (product['price'] >= 100) {
      print(
        "Expensive Product: ${product['title']}, Price: ${product['price']}",
      );
    }
  }

  //Task 3.8 - Set operations
  Set<int> a = {1, 2, 3, 4};
  Set<int> b = {3, 4, 5};

  print("Union: ${a.union(b)}");
  print("Intersection: ${a.intersection(b)}");
  print("Difference: ${a.difference(b)}");
// Task 3.9 - Map of lists (grouping)
  List<String> words = ["apple", "ant", "banana", "ball", "cat"];

  Map<String, List<String>> groupedWords = {};

  for (var word in words) {
    String firstLetter = word[0];
    if (groupedWords.containsKey(firstLetter)) {
      groupedWords[firstLetter]!.add(word);
    } else {
      groupedWords[firstLetter] = [word];
    }
  }

  print(groupedWords);
}
