import 'package:flutter/material.dart';

class CountNumber extends StatefulWidget {
  const CountNumber({super.key});

  @override
  State<CountNumber> createState() => _CountNumberState();
}

class _CountNumberState extends State<CountNumber> {
  // --- PHẦN LOGIC GIỮ NGUYÊN ---
  int numberCount = 0;
  Color textColor =
      Colors.white; // Đổi mặc định thành trắng cho nổi trên nền tối

  void _increaseNumber() {
    setState(() {
      numberCount++;
      textColor = Colors.greenAccent; // Dùng màu Accent cho sáng hơn
    });
  }

  void _decreaseNumber() {
    setState(() {
      numberCount--;
      textColor = Colors.redAccent;
    });
  }

  void _resetNumber() {
    setState(() {
      numberCount = 0;
      textColor = Colors.white;
    });
  }
  // -----------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C), // Màu nền tối hiện đại
      appBar: AppBar(
        title: const Text(
          "COUNTER APP",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent, // AppBar trong suốt
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Khối hiển thị số
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D44), // Màu nền của Card
                borderRadius: BorderRadius.circular(30), // Bo góc tròn
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'GIÁ TRỊ HIỆN TẠI',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$numberCount',
                    style: TextStyle(
                      fontSize: 80, // Font chữ to hơn
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // Hàng nút bấm
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút GIẢM
                _buildCustomButton(
                  label: "Giảm",
                  color: Colors.redAccent.withOpacity(0.2), // Nền mờ
                  textColor: Colors.redAccent,
                  icon: Icons.remove,
                  onPress: _decreaseNumber,
                ),

                const SizedBox(width: 20),

                // Nút RESET
                _buildCustomButton(
                  label: "Đặt lại",
                  color: Colors.white10,
                  textColor: Colors.white,
                  icon: Icons.refresh,
                  onPress: _resetNumber,
                ),

                const SizedBox(width: 20),

                // Nút TĂNG
                _buildCustomButton(
                  label: "Tăng",
                  color: Colors.greenAccent.withOpacity(0.2),
                  textColor: Colors.greenAccent,
                  icon: Icons.add,
                  onPress: _increaseNumber,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Hàm tạo nút chung để code ngắn gọn, dễ nhìn
  Widget _buildCustomButton({
    required String label,
    required Color color,
    required Color textColor,
    required IconData icon,
    required VoidCallback onPress,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bo góc nút
        ),
        elevation: 0, // Bỏ bóng đổ mặc định cho phẳng
      ),
      onPressed: onPress,
      child: Column(
        children: [
          Icon(icon, size: 28),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
