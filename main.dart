import 'dart:io';

// Encapsulation
class Person {
  final String _name;
  final int _age;

  Person(this._name, this._age);

  String get name => _name;
  int get age => _age;

  String getInfo() {
    return 'Name: $name, Age: $age';
  }
}

// Inheritance & Method Overriding
class Driver extends Person {
  final String vehicle;

  Driver(String name, int age, this.vehicle) : super(name, age);

  @override
  String getInfo() {
    return 'Name: $name, Age: $age, Vehicle: $vehicle';
  }
}

// Abstraction
abstract class Ride {
  double calculateFare(double distance);
}

// Implementation
class BikeRide implements Ride {
  final double baseFare;
  final double perKmRate;

  BikeRide({this.baseFare = 20.0, this.perKmRate = 10.0});

  @override
  double calculateFare(double distance) {
    return baseFare + (perKmRate * distance);
  }
}

// Polymorphism
void printFare(Ride ride, double distance) {
  double fare = ride.calculateFare(distance);
  print('Ride Distance: ${distance.toStringAsFixed(2)} km');
  print('Total Fare: ${fare.toStringAsFixed(2)} TK');
}

void main() {
  // User input for Driver
  stdout.write('Enter driver name: ');
  String name = stdin.readLineSync()!;

  stdout.write('Enter driver age: ');
  int age = int.parse(stdin.readLineSync()!);

  stdout.write('Enter vehicle type: ');
  String vehicle = stdin.readLineSync()!;

  // Create Driver object
  Driver driver = Driver(name, age, vehicle);

  print('\n--- Driver Information ---');
  print(driver.getInfo());

  // User input for Ride
  stdout.write('\nEnter ride distance (km): ');
  double distance = double.parse(stdin.readLineSync()!);

  Ride ride = BikeRide(baseFare: 30.0, perKmRate: 12.0);

  print('\n--- Ride Fare Details ---');
  printFare(ride, distance);
}
