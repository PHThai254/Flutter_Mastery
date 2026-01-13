import 'dart:math';
// Bài 1: Máy tính cơ bản:
String calculate(double a, double b, String operator) {
    switch (operator) {
        case '+':
            return "${a + b}";
        case '-':
            return "${a - b}";
        case '*':
            return "${a * b}";
        case '/':
            if (b != 0) {
                return "${a / b}";
            } else {
                return "Lỗi: Chia cho 0 không xác định!";
            }
        default:
            return "Lỗi: Phép toán không hợp lệ!";
    }
}

// Bài 2: Giải phương trình bậc 2:
String solveQuadratic(double a, double b, double c) {
    if (a == 0) {
        // Edge case: Nếu a = 0 thì thành pt bậc 1: bx + c = 0
    //     if (b == 0) {
    //         return (c == 0) ? "Phương trình vô số nghiệm." : "Phương trình vô nghiệm.";
    //     } else {
    //         double x = -c / b;
    //         return "Phương trình bậc nhất có nghiệm: x = $x";
    //     }
        if (b == 0) return (c == 0) ? "Phương trình vô số nghiệm." : "Phương trình vô nghiệm.";
        return "Phương trình bậc nhất có nghiệm: x = ${-c / b}";
    }
        
    double delta = b * b - 4 * a * c;

    if (delta > 0) {
        double x1 = (-b + sqrt(delta)) / (2 * a);
        double x2 = (-b - sqrt(delta)) / (2 * a);
        return "Nghiệm phân biệt: x1 = $x1, x2 = $x2";
    } else if (delta == 0) {
        double x1 = -b / (2 * a);
        return "Nghiệm kép: x1 = x2 = $x1";
    } else {
        return "Phương trình vô nghiệm.";
    }
}


// Hàm main - Nơi chương trình bắt đầu chạy
void main() {
  print("--- BÀI 1: MÁY TÍNH ---");
  print("10 + 5 = ${calculate(10, 5, '+')}");
  print("10 / 0 = ${calculate(10, 0, '/')}");

  print("\n--- BÀI 2: PT BẬC 2 ---");
  print("x^2 - 5x + 6 = 0 -> ${solveQuadratic(1, -5, 6)}");
  
  print("\n--- BÀI 3: NULL SAFETY ---");
  // Bài 3: Code phải ném vào trong main()
  String? description; // Biến có thể null
  
  // Toán tử ??: Nếu description null thì lấy "No description"
  String result1 = description ?? "No description"; 
  print("Result 1: $result1"); 

  description = "This is a Dart program.";
  // Toán tử ?.: Nếu description có dữ liệu mới lấy length
  print("Result 2 (Length): ${description?.length}"); 
}