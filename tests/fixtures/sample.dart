// Named class
class Animal {
  String name;
  Animal(this.name);
  void speak() {}
}

// Abstract class
abstract class Shape {
  double area();
}

// Mixin
mixin Flyable {
  void fly() {}
}

// Enum
enum Color { red, green, blue }

// Named extension (should be captured)
extension StringUtils on String {
  bool get isBlank => trim().isEmpty;
}

// Unnamed extension (should NOT create a bogus "on" node)
extension on int {
  bool get isEven => this % 2 == 0;
}

// Extension type (should NOT create a bogus "type" node)
extension type Meters(double value) {
  Meters operator +(Meters other) => Meters(value + other.value);
}

import 'dart:core';
export 'package:mylib/mylib.dart';
