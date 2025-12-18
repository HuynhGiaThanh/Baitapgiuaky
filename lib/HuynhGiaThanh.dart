import 'package:flutter/material.dart';

// --- IMPORT CÁC BÀI TẬP CỦA BẠN ---
import 'guide_to_layout.dart';
import 'my_class.dart';
import 'my_place.dart';
import 'myhelloworld.dart';
import 'doi_mau.dart';
import 'CountdownTimer.dart';
import 'dangky.dart';
import 'dem_so.dart';
import 'my_product.dart';
import 'form_dangnhap.dart';
import 'dang_nhap.dart';
import 'HuynhGiaThanhProfile.dart';
import 'new_list_page.dart';
import 'myhomepage.dart';
import 'BmiCalculatorScreen.dart';

// --- MODEL CHO MENU ITEM ---
class AppPage {
  final String title;
  final Widget widget;
  final IconData icon;

  AppPage(this.title, this.widget, this.icon);
}

// --- WIDGET CHÍNH (MÀN HÌNH) ---
class HuynhGiaThanhMain extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HuynhGiaThanhMain({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HuynhGiaThanhMain> createState() => _HuynhGiaThanhMainState();
}

class _HuynhGiaThanhMainState extends State<HuynhGiaThanhMain> {
  int _selectedIndex = 0; // Dùng index thay vì String key để quản lý dễ hơn

  // Danh sách các trang (Sắp xếp code gọn gàng hơn)
  final List<AppPage> _pages = [
    AppPage('Trang Chủ', const Huynhgiathanhprofile(), Icons.person),

    AppPage('My Homepage', const Myhomepage(), Icons.hotel),
    AppPage('My Class', const MyClass(), Icons.class_),
    AppPage('My Place', const MyPlace(), Icons.place),
    AppPage('Đổi Màu Nền', const ColorChanger(), Icons.color_lens),
    AppPage('Đếm Số', const CountNumber(), Icons.exposure_plus_1),
    AppPage('Đếm thời gian', const CountdownTimer(), Icons.timer),
    AppPage('Tin Tức', const NewsListPage(), Icons.newspaper),
    AppPage('Cửa Hàng', const MyProduct(), Icons.shopping_bag),
    AppPage('Đăng Nhập API', LoginAPI(), Icons.api),
    AppPage('Đăng Ký', const Register(), Icons.app_registration),
    AppPage('Form Đăng Nhập', Login(), Icons.login),
    AppPage('Layout', const GuideToLayout(), Icons.layers),
    AppPage('Hello World', const Myhelloworld(), Icons.waving_hand),
    AppPage('Tính BMI', const BmiCalculatorScreen(), Icons.calculate),
  ];

  void _selectPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = _pages[_selectedIndex];
    final isHomePage = _selectedIndex == 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isHomePage ? 'Huỳnh Gia Thành' : currentPage.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: widget.isDark ? 'Chuyển sang sáng' : 'Chuyển sang tối',
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: widget.isDark ? const Color(0xFF1E1E1E) : Colors.white,
        child: Column(
          children: [
            // Header tùy chỉnh
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: widget.isDark ? Colors.grey[900] : Colors.blue,
                image: const DecorationImage(
                  image: AssetImage(
                    'assets/images/background.jpg',
                  ), // Ảnh nền header nếu có
                  fit: BoxFit.cover,
                  opacity: 0.3,
                ),
              ),
              accountName: const Text(
                "Huỳnh Gia Thành",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("22T1020433 - Nhóm 5"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/avt..jpg'),
              ),
            ),

            // Danh sách menu
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: _pages.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, indent: 60),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  final isActive = index == _selectedIndex;

                  return ListTile(
                    leading: Icon(
                      page.icon,
                      color: isActive
                          ? Colors.blue
                          : (widget.isDark ? Colors.white70 : Colors.grey),
                    ),
                    title: Text(
                      page.title,
                      style: TextStyle(
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isActive ? Colors.blue : null,
                      ),
                    ),
                    tileColor: isActive
                        ? (widget.isDark
                              ? Colors.blue.withOpacity(0.2)
                              : Colors.blue.shade50)
                        : null,
                    onTap: () => _selectPage(index),
                  );
                },
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Phiên bản 2.0 - Huỳnh Gia Thành",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        // Sử dụng IndexedStack để giữ trạng thái các trang nếu cần, hoặc chỉ hiển thị widget
        child: currentPage.widget,
      ),
    );
  }
}
