# 🚀 Day 02: OOP & Asynchronous Programming

Chào mừng đến với **Ngày 2**. Hôm nay tập trung vào hai trụ cột quan trọng nhất của Flutter: **Tư duy hướng đối tượng (OOP)** để xây dựng Widget và **Xử lý bất đồng bộ (Async)** để làm việc với API/Database.

---

## 📚 I. Lý thuyết cốt lõi (Core Concepts)

### 1. Advanced OOP in Dart
Flutter sử dụng triệt để OOP. Hiểu rõ Class giúp việc viết Widget trở nên dễ dàng.

* **Named Constructors:** Khởi tạo đối tượng theo nhiều cách khác nhau (VD: `fromMap`, `fromJson`).
* **Mixins (`with`):** Chia sẻ tính năng giữa các class không cùng cha (Đặc sản của Dart).
* **Encapsulation (Đóng gói):** Giấu dữ liệu bằng biến private (`_Variable`) và dùng `getter` để truy cập.

```dart
// Ví dụ về Mixin
mixin Flyable {
  void fly() => print("I can fly 🚀");
}

class SuperDuck extends Animal with Flyable {
  // Named Constructor
  SuperDuck.guest() : super(name: "Guest");
}
```

### 2. Functional Programming with Collections

| Hàm | Công dụng | Ứng dụng trong Flutter |
| :--- | :--- | :--- |
| `.map((e) => ...)` | Biến đổi từng phần tử | Chuyển `List<Data>` thành `List<Widget>`. |
|`.where((e) => ...)` | Lọc phần tử theo điều kiện. | Lọc danh sách search, ẩn hiện item. |
|`.reduce((a, b) => ...)`| Gộp danh sách thành 1 giá trị. | Tính tổng tiền, tổng điểm. |

```dart
  // Tính tổng điểm số chẵn
var total = [1, 2, 3, 4]
    .where((e) => e % 2 == 0) // Lọc [2, 4]
    .reduce((a, b) => a + b); // Cộng 2 + 4 = 6
```
### 3. Asynchronous (Bất đồng bộ)
Cơ chế **Non-blocking** giúp UI không bị đơ khi tải dữ liệu nặng.
* `Future<T>`: Một giá trị sẽ có trong tương lai.
* `async`: Đánh dấu hàm bất đồng bộ.
* `await`: Tạm dừng hàm hiện tại, đợi Future hoàn thành (nhưng không chặn main thread).

```dart
Future<void> loadData() async {
  print("⏳ Loading...");
  await Future.delayed(Duration(seconds: 2)); // Giả lập mạng lag
  print("✅ Done!");
}
```
---
## II. Bài tập thực hành (Project: School Management)
Xây dựng hệ thống quản lý sinh viên console app.

📁 **Cấu trúc Code (Refactored & Clean)**
**Bài học lớn nhất:** Đưa logic tính toán về đúng nơi của nó (Model), không để ở Controller.

### 1.Class `Student` (Model)
Chịu trách nhiệm giữ dữ liệu và tự tính toán các thuộc tính của chính nó (`average`, `rank`).

```dart
class Student {
  final String id;
  final String name;
  final List<int> scores;

  Student({required this.id, required this.name, required this.scores});

  // Getter: Logic tính toán được đóng gói tại đây
  double get average {
    if (scores.isEmpty) return 0;
    return scores.reduce((a, b) => a + b) / scores.length;
  }

  String get rank {
    if (average >= 8) return "Giỏi";
    if (average >= 6.5) return "Khá";
    return "Trung bình";
  }
}
```
### 2.Class `School` (Controller)
Chịu trách nhiệm quản lý danh sách và giả lập tải dữ liệu.

```dart
class School {
  List<Student> _students = [];

  // Async method mô phỏng call API
  Future<void> loadData() async {
    await Future.delayed(Duration(seconds: 2));
    _students.add(Student(id: "1", name: "An", scores: [9, 10]));
  }
  
  void printGoodStudents() {
    // Code rất gọn nhờ logic đã nằm trong Model
    var goodOnes = _students.where((s) => s.rank == "Giỏi");
    // ... in ra danh sách
  }
}
```
## III.Ghi chú quan trọng (Best Practices)
1. **Logic Placement:** "Class nào giữ dữ liệu, class đó xử lý dữ liệu". Đừng viết logic tính toán lung tung ở hàm `main` hay class quản lý.
2. **Await Futures:** Luôn nhớ dùng `await` khi gọi hàm trả về Future nếu cần kết quả đó để chạy tiếp.
3. **Code Scannability:** Sử dụng Arrow function `=>` cho các hàm 1 dòng để code thoáng và dễ đọc hơn. 

---
*Created by Pham Hong Thai - Day 02 of Flutter Mastery Journey*