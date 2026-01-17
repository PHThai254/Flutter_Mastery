class Student {
  final String id;
  final String name;
  final List<int> scores;

  Student({required this.id, required this.name, required this.scores});
}

class School {
  List<Student> _students = [];

  void addStudent(Student s) => _students.add(s);

  Future<void> loadData() async {
    print("Đang tải dữ liệu từ máy chủ...");
    await Future.delayed(Duration(seconds: 2));
    _students.add(Student(id: "1", name: "A", scores: [9, 10]));
    _students.add(Student(id: "2", name: "B", scores: [5, 6]));
    _students.add(Student(id: "3", name: "C", scores: [8, 7]));
    print("Tải xong!");
  }
  
  // Viết hàm printGoodStudents dùng .where ở đây
    void printGoodStudents() {
        var goodStudents = _students.where((student) {
        double avgScore = student.scores.reduce((a, b) => a + b) / student.scores.length;
        return avgScore >= 8.0;
        });
    
        print("Danh sách học sinh giỏi:");
        for (var student in goodStudents) {
        print("ID: ${student.id}, Name: ${student.name}");
        }
    }
}

void main() async {
  School mySchool = School();
  await mySchool.loadData(); // Nhớ await nhé!
  // Gọi hàm in danh sách giỏi
  mySchool.printGoodStudents();
}