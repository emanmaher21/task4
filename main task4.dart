void main() {
  Student student = Student(
    name: 'Ali',
    id: 2023,
    grades: [50, 60, 70, 80],
  );
  Teacher teacher = Teacher(
    name: 'Mr. omar',
    salary: 8000,
    phone: '0123456789',
  );
  print('Student Calculations');
  print('Average: ${student.calculateAverage()}');

  print('\nTeacher Calculations');
  print('Total Salary (with bonus): ${teacher.calculateSalary(bonus: 500)}');

  print('\nPolymorphism Output ');

  SchoolService service = SchoolService();
  service.printPersonData(student);
  print('');
  service.printPersonData(teacher);
}

class Person {
  String name;
  String? phone;
  Person({required this.name, this.phone});
  void printInfo() {
    print("name=$name");
    if (phone == null) {
      print('No phone number');
    } else {
      print("phone=$phone");
    }
  }
}

class Student extends Person {
  int id;
  List<int>? grades;
  Student({
    required this.id,
    required String name,
    this.grades,
    String? phone,
  }) : super(name: name, phone: phone);
  double calculateAverage() {
    final Grades = grades;
    if (Grades == null) {
      return 0;
    } else {
      return Grades.reduce((a, b) => a + b) / Grades.length;
    }
  }

  void printInfo() {
    super.printInfo();
    print('Student ID: $id');
    print('Average Grade: ${calculateAverage()}');
  }
}

class Teacher extends Person {
  double salary;
  Teacher({
    required String name,
    required this.salary,
    String? phone,
  }) : super(name: name, phone: phone);
  double calculateSalary({double bonus = 0}) {
    return salary + bonus;
  }
}

class SchoolService {
  void printPersonData(Person person) {
    if (person is Student) {
      print('This is a student');
    } else if (person is Teacher) {
      print('This is a teacher');
    }
    person.printInfo();
  }
}
