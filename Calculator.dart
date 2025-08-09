import 'dart:io';

void main() {
  print("Basic Calculator App");
  
  stdout.write("First number: ");
  var a = double.parse(stdin.readLineSync()!);
  
  stdout.write("Operation (+, -, *, /): ");
  var op = stdin.readLineSync();
  
  stdout.write("Second number: ");
  var b = double.parse(stdin.readLineSync()!);
  
  var answer = calculate(a, op!, b);
  
  if (answer != null) {
    print("Answer: $answer");
  }
}

double? calculate(double x, String operation, double y) {
  if (operation == "+") return x + y;
  if (operation == "-") return x - y;
  if (operation == "*") return x * y;
  if (operation == "/") {
    if (y != 0) return x / y;
    print("Error: Cannot divide by zero");
    return null;
  }
  print("Error: Invalid operation");
  return null;
}