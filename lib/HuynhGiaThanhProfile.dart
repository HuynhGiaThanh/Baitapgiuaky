import 'package:flutter/material.dart';

class Huynhgiathanhprofile extends StatelessWidget {
  const Huynhgiathanhprofile({super.key});

  @override
  Widget build(BuildContext context) {
    // Xác định chế độ sáng/tối
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Bộ màu sắc chủ đạo
    final Color primaryColor = isDark
        ? Colors.tealAccent
        : const Color(0xFF4A90E2);
    final Color backgroundColor = isDark
        ? const Color(0xFF1A1A2E)
        : const Color(0xFFF5F7FA);
    final Color cardColor = isDark ? const Color(0xFF16213E) : Colors.white;
    final Color textColor = isDark ? Colors.white : const Color(0xFF2D3436);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Phần Header & Avatar ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Background Gradient cong nhẹ
                Container(
                  height: 240,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [Colors.black87, Colors.blueGrey.shade900]
                          : [const Color(0xFF4A90E2), const Color(0xFF00C6FF)],
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                ),

                // Avatar nằm đè lên ranh giới
                Positioned(
                  bottom: -60,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: cardColor,
                        width: 5,
                      ), // Viền trắng/tối bao quanh
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.grey.shade300,
                      // LƯU Ý: Đảm bảo đường dẫn ảnh đúng trong pubspec.yaml
                      backgroundImage: const AssetImage(
                        'assets/images/avt..jpg',
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 70), // Khoảng cách bù cho Avatar
            // --- Tên và Chức danh ---
            Text(
              "Huỳnh Gia Thành",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: textColor,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Mobile Developer",
                style: TextStyle(
                  fontSize: 16,
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- Card thông tin chi tiết ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildInfoTile(
                      icon: Icons.school_rounded,
                      label: "Học phần",
                      value: "Lập trình thiết bị di động",
                      iconColor: Colors.orangeAccent,
                      textColor: textColor,
                    ),
                    _buildDivider(isDark),
                    _buildInfoTile(
                      icon: Icons.badge_rounded,
                      label: "Mã Sinh Viên",
                      value: "22T1020433",
                      iconColor: Colors.blueAccent,
                      textColor: textColor,
                    ),
                    _buildDivider(isDark),
                    _buildInfoTile(
                      icon: Icons.groups_rounded,
                      label: "Nhóm",
                      value: "Nhóm 5",
                      iconColor: Colors.greenAccent,
                      textColor: textColor,
                    ),
                    _buildDivider(isDark),
                    _buildInfoTile(
                      icon: Icons.person_pin_rounded,
                      label: "Giảng Viên",
                      value: "ThS. Nguyễn Dũng",
                      iconColor: Colors.purpleAccent,
                      textColor: textColor,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Footer nhỏ (Optional)
            Text(
              "Hue University of Sciences © 2025",
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget con để vẽ từng dòng thông tin
  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    required Color textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Row(
        children: [
          // Icon Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),

          // Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis, // Tránh tràn chữ
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget đường kẻ phân cách
  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 1,
      color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
      indent: 70, // Thụt vào để thẳng hàng với text, bỏ qua icon
      endIndent: 20,
    );
  }
}
