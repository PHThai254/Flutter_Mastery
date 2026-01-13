void classifyEmployee({required String name, double? salary, int kpi = 100}) {
    if (salary == null) {
        print("Nhân viên $name đang thử việc.");
    }
    else {
        // Dart là ngôn ngữ kiểu tĩnh, phải khai báo kiểu dữ liệu 'double' cho biến mới
        // double bonus;
        // if (kpi > 100) {
        //     bonus = salary * 0.1;
        // }else {
        //     bonus = 0;
        // }
        // Thay vì viết 5 dòng if-else, ta viết:
        // Cấu trúc: (Điều kiện) ? Giá_trị_đúng : Giá_trị_sai; (Toán tử 3 ngôi)
        double bonus = (kpi > 100) ? salary * 0.1 : 0;
        double totalIncome = salary + bonus;

        // Dùng toStringAsFixed(0) để bỏ số thập phân thừa (.0) cho đẹp
        print("Nhân viên $name: Tổng thu nhập = ${totalIncome.toStringAsFixed(0)}");
    }
}

void main() {
    // Test thử các trường hợp:
    classifyEmployee(name : "Hùng"); // Case null salary: Thử việc
    classifyEmployee(name : "Dũng", salary: 1000, kpi: 110); // Case có bonus
    classifyEmployee(name: "Lan", salary: 1000, kpi: 90); // Case không bonus
}