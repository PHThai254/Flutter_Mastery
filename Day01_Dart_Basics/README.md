# 🚀 Day 01: Dart Basics & Environment Setup

Chào mừng đến với ngày đầu tiên trong hành trình **60 ngày làm chủ Flutter**.
**Mục tiêu:** Thiết lập môi trường phát triển (Flutter SDK, Android Studio) và nắm vững tư duy cốt lõi của ngôn ngữ Dart (đặc biệt là Null Safety).

---

## :books: I. Tổng hợp lý thuyết (`main.dart`)

### 1. Biến & Kiểu dữ liệu (Variables & Data Types)

| Từ khóa | Đặc điểm | Lời khuyên |
| :--- | :--- | :--- |
| **`var`** | Dart tự suy luận kiểu (Type Inference). Một khi đã gán là `String`, không thể gán thành `int`. | ✅ **Nên dùng** cho biến cục bộ. |
| **`dynamic`** | Tắt chức năng kiểm tra kiểu. | ⚠️ **Hạn chế tối đa**, chỉ dùng khi làm việc với JSON phức tạp. |

#### Phân biệt `final` vs `const`
* **`const` (Compile-time):** Giá trị phải biết **trước khi** chạy app.
* **`final` (Runtime):** Giá trị được xác định **khi code chạy** đến dòng đó.
    > *Ví dụ:* `final time = DateTime.now();` (Hợp lệ) vs `const time = DateTime.now();` (Lỗi).

### 2. Null Safety (:shield: Quan trọng)
Từ Dart 2.12, biến mặc định **không thể** chứa giá trị `null`.

* **`String name`**: Không bao giờ được null.
* **`String? name`**: Cho phép null.
* **`name!`**: Khẳng định biến không null (Dễ gây crash nếu sai).
* **`name?.length`**: Truy cập an toàn (Safe access).
* **`??`**: Toán tử gán mặc định (Null coalescing).
    ```dart
    String validName = name ?? 'User'; // Nếu name null thì lấy 'User'
    ```
### 3. Hàm (Functions) & Named Parameters
Trong Flutter, **Named Parameters** (Tham số đặt tên) là chuẩn mực để code dễ đọc.

```dart
// Cách khai báo: Dùng { }
void buildUser({required String name, int? age}) {
  print("User: $name, Age: $age");
}

// Cách gọi: Rõ ràng, không sợ nhầm vị trí
buildUser(name: "Tai", age: 25);
```


## 💻 II. Bài tập thực hành
### 📂 File: exercises.dart
Bài toán: Hệ thống phân loại nhân viên.

Logic: Kiểm tra lương null, tính thưởng KPI và in tổng thu nhập.

```dart
void classifyEmployee({required String name, double? salary, int kpi = 100}) {
  if (salary == null) {
    print("Nhân viên $name đang thử việc.");
  } else {
    // Logic tính thưởng ngắn gọn
    double bonus = (kpi > 100) ? salary * 0.1 : 0;
    double totalIncome = salary + bonus;
    print("Nhân viên $name: Tổng thu nhập = ${totalIncome.toStringAsFixed(0)}");
  }
}
```
### 📂 File: day_01_practice.dart
Tổng hợp các thuật toán cơ bản sử dụng switch-case và logic toán học.

✅ **`Bài 1`**: Máy tính cơ bản
* **Hàm**: calculate(double a, double b, String operator)
* **Yêu cầu**: Trả về String kết quả, xử lý chia cho 0.

✅ **`Bài 2`**: Giải phương trình bậc 2
* **Hàm**: solveQuadratic(double a, double b, double c)
* **Yêu cầu**: Giải pt $ax^2 + bx + c = 0$, trả về thông báo nghiệm cụ thể.

✅ **`Bài 3`**: Null Safety CheckerCode snippet kiểm tra null an toàn:

```dart
String? description;
// Cách check chuẩn, không dùng if (description == null)
String result = description ?? "No description";
print(result);
print(description?.length); // In ra null nếu description null
```

### 📝 Ghi chú (Notes)
* **`Strict Typing`**: Luôn định nghĩa kiểu trả về cho hàm (VD: String calculate(...) thay vì để trống).

* **`Scope`**: Code thực thi (if, print, for...) phải nằm trong hàm (như main()), chỉ khai báo biến/hàm mới được nằm ngoài (top-level).

* **`Imports`**: Nhớ import 'dart:math'; khi dùng hàm toán học như sqrt.