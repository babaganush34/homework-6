import 'person.dart';
import 'subjects.dart';
import 'student.dart';
import 'teacher.dart';

void main() {
  Person person1 = Person('Abai Azimkanov', 18, false);
  person1.introduce();
  print('\n');
  print('-' * 30);
  print('\n');
  Map<Subject, double> abaiMarks = {
    Subject.calculus: 58,
    Subject.microeconomics: 100,
    Subject.accounting: 100,
  };
  Student abaiStudent = Student('Abai Azimkanov', 18, false, abaiMarks);
  abaiStudent
      .introduce(); // я случайно переопределил introduce чтобы он выводил средний балл и не могу исправить теперь(прочтите в geeks.online, я там все расписал)
  abaiStudent.showMarks();

  print('\n');

  Map<Subject, double> thorMarks = {
    Subject.calculus: 100,
    Subject.microeconomics: 79,
    Subject.accounting: 90,
  };
  Student thorStudent = Student('Thor Oddinson', 20, false, thorMarks);
  thorStudent.introduce(); // здесь та же проблема
  thorStudent.showMarks();

  print('\n');
  Teacher teacher1 = Teacher('Adam Brashear', 45, true, 25);
  teacher1.introduce(); // и тут та же проблема
  teacher1.calculateSalary();
}
