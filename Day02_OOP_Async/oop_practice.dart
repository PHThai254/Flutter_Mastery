// 1. Định nghĩa Mixin (Khả năng đặc biệt)
// Mixin giúp chia sẻ code mà không cần kế thừa cha-con
mixin Flyable {
    void fly() {
        print("Đang bay ở độ cao 1000m!");
    }
}

// 2. Class Cha (Base Class)
abstract class Animal {
    String name;
    Animal(this.name); // Constructor rút gọn

    void makeSound(); // Hàm trừu tượng (Con bắt buộc phải viết lại)
}

// 3. Class Con (Kế thừa Animal + Có khả năng Bay)
class SuperDuck extends Animal with Flyable {
    String color;

    // Named Constructor (Cực dùng nhiều trong Flutter)
    SuperDuck({required String name, required this.color}) : super(name);

    @override
    void makeSound() {
        print("$name kêu: Quạc quạc! (Màu lông: $color)");
    }
}

class Bird extends Animal with Flyable {
    Bird({required String name}) : super(name);

    @override
    void makeSound() {
        print("$name kêu: Chíp Chíp!");
    }
}


void main() {
    // Tạo đối tượng bằng Named Arguments
    var donald = SuperDuck(name: "Donald", color: "Trắng");

    donald.makeSound(); // Dùng hàm của chính nó
    donald.fly();       // Dùng hàm mượn từ Mixin

    var whiteEye = Bird(name: "White-eye"); // Chim vành khuyên
    whiteEye.makeSound();
    whiteEye.fly();
}