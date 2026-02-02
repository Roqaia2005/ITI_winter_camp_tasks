import '3.8_first_file.dart';

void main() {
  Test test = Test(0);

  test.privateField; //accept getter
  // test._privateField; //not accept access provide from outside
  ;
}
