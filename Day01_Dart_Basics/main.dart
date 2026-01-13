// main() là cửa ngõ của mọi chương trình Dart/Flutter
// Không có nó, app không chạy
void main() {
    print("=== Phần 1: BIẾN & HẰNG SỐ ===");

    // 1. Khai báo biến
    // dynamic và var đều tự suy nghĩ kiểu dữ liệu, nhưng khác nhau:
    // dynamic name = "Phạm Hồng Thái"; // OK. dynamic cho phép đổi kiểu dữ liệu (Tắt chức năng kiểm tra kiểu => Hạn chế dùng)
    // name = 123; // OK với dynamic
    // var: Dart tự hiểu đây là String. Nên dùng khi biến cục bộ.
    var name = "Phạm Hồng Thái"; // Tốt hơn dynamic, nhưng không đổi kiểu được nữa.
    // name = 123; // Lỗi! Không đổi kiểu được.


    // String, int, double, bool: Khai báo tường minh. Nên dùng cho biến Class.
    int age = 21;
    double score = 9.5;
    bool isAI = false;

    // 2. final vs const (Cực quan trọng trong Flutter)
    // final: Giá trị cố định, nhưng có thể chờ code chạy mới biết giá trị (Runtime).
    final timeNow = DateTime.now(); // OK, vì khi chạy mới lấy giờ.
    
    // const: Giá trị cố định, phải biết NGAY khi viết code (Compile-time).
    // const timeConst = DateTime.now(); // LỖI! Máy chưa chạy sao biết giờ?
    const pi = 3.14;

    print("Tên: $name, Tuổi: $age, Giờ tạo: $timeNow");

    print("\n=== Phần 2: NULL SAFETY (CÁI BẪY CHẾT NGƯỜI) ===");
    // Dart mặc định KHÔNG cho phép null để tránh lỗi crash app.

    // String email; // Lỗi ngay! Phải gán giá trị.
    String? email; // Thêm dấu ? -> Cho phép null.

    // email = "admin@gmail.com";

    // Toán tử ?? (Nếu null thì lấy giá trị sau)
    // Nếu email null, biến userEmail sẽ là "No Email".
    String userEmail = email ?? "No Email";
    print("User Email: $userEmail");

    // Toán từ ?.(An toàn)
    // Nếu email null, in ra null thay vì crash app.
    print("Độ dài email: ${email?.length}");
}