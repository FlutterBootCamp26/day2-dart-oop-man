abstract class Person {
  final int? age;
  final String name;

  Person({required this.name, this.age});

  void printData() {
    print("name is $name,\nage is $age");
  }

  void returnId() {}
  void returnId2();
}

class Student extends Person {
  int? qq;
  final double grade;

  void printStudent() {
    super.printData();
    print("grade is $grade");
  }

  @override
  void printData() {
    print("name is $name,age is $age,grade is $grade");
  }

  Student({required super.name, required super.age, required this.grade,this.qq});

  @override
  void returnId2() {}
}

void main() {
  // ======================= constructor ========================
  // Person p1 = Person(name: "Salem");

  // ======================= Models ========================
  Map user = {"name": "Saleh", "age": 22};

  // Person p2 = Person(age:user["age"],name: user["name"] );
  // print(p2.age);

  // ======================= inheritance ========================

  Student s1 = Student(name: "Mohammed", age: 24, grade: 3.99);

  s1.printData();
}