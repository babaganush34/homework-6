import 'person.dart';

class Teacher extends Person {
  int experience;
  late double salary;
  static final double _baseSalary = 50000.0;
  Teacher(super.fullName, super.age, super.isMarried, this.experience){
    salary = calculateSalary();
  }
  double calculateSalary() {
    double currentCalculatedSalary = _baseSalary;
    if (experience > 3) {
      int bonusYears = experience - 3;
      for (int i = 0; i < bonusYears; i++) {
        currentCalculatedSalary *= 1.05;
      }
    }
    if (isMarried == true) {
      currentCalculatedSalary += 5000;
    }
    salary = currentCalculatedSalary;
    print('Experience: $experience;\nSalary: ${salary.toStringAsFixed(1)}.');
    return currentCalculatedSalary;
  }
}
