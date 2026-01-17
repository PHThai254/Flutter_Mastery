void main() {
    // Giả sử dây là dữ liệu lấy từ API về
    List<Map<String, dynamic>> users = [
        {"name": "An", "age": 20, "isVip": true},
        {"name": "Bình", "age": 17, "isVip": false},
        {"name": "Cường", "age": 25, "isVip": true},
        {"name": "Dũng", "age": 30, "isVip": false},
    ];

    print("--- 1. Lọc user trên 18 tuổi và là VIP (.where) ---");
    // where: Giống bộ lọc cà phê, chỉ giữ lại cái thỏa mãn điều kiện
    var vips = users.where((u) => u["age"] > 18 && u["isVip"] == true);
    print(vips.toList());

    print("\n--- 2. Chỉ lấy tên để hiển thị lên UI (.map) ---");
    // map: Biến đổi từng phần tử (từ Object -> String)
    List<String> userNames = users.map((u) => u["name"] as String).toList();
    print(userNames);
}