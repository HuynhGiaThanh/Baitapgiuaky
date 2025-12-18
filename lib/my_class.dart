import 'package:flutter/material.dart';

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách khóa học"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          // Nút này để test tính năng random lại khi bấm
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Trong Stateless widget, cách đơn giản nhất để reload là
              // Navigator push lại hoặc dùng Stateful.
              // Nhưng ở đây khi bạn Hot Reload nó sẽ tự random.
              (context as Element).markNeedsBuild();
            },
          ),
        ],
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    // 1. Dữ liệu gốc
    final data = <Course>[
      Course(
        title: 'XML và ứng dụng',
        instructor: 'Dũng Nguyễn',
        students: '50 học viên',
        image: 'assets/images/anh1.jpg',
      ),
      Course(
        title: 'Lịch sử Đảng cộng sản Việt Nam',
        instructor: 'Nguyễn Thị Hiền',
        students: '120 học viên',
        image: 'assets/images/anh2.jpg',
      ),
      Course(
        title: 'Android nâng cao',
        instructor: 'Minh Trần',
        students: '80 học viên',
        image: 'assets/images/anh3.jpg',
      ),
      Course(
        title: 'Lập trình hướng đối tượng',
        instructor: 'Hồ Thị Kim Thoa',
        students: '200 học viên',
        image: 'assets/images/anh4.jpg',
      ),
      Course(
        title: 'Toán rời rạc',
        instructor: 'Trần Duy Anh',
        students: '60 học viên',
        image: 'assets/images/anh5.jpg',
      ),
      Course(
        title: 'Java nâng cao',
        instructor: 'Nguyễn Hoàng Hà',
        students: '40 học viên',
        image: 'assets/images/anh6.jpg',
      ),
      Course(
        title: 'Đồ án CNPM',
        instructor: 'Nguyễn Văn Trung',
        students: '40 học viên',
        image: 'assets/images/anh7.jpg',
      ),
      Course(
        title: 'Giải tích',
        instructor: 'Nguyễn Đắc Liêm',
        students: '70 học viên',
        image: 'assets/images/anh8.jpg',
      ),
    ];

    // 2. XÁO TRỘN VỊ TRÍ (RANDOM)
    data.shuffle();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      itemBuilder: (BuildContext context, int index) {
        return item(data[index]);
      },
    );
  }

  Widget item(Course course) {
    return Container(
      height: 180, // Tăng chiều cao để ảnh hiển thị đẹp hơn
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // 3. ẢNH FULL NỀN (BACKGROUND IMAGE)
        image: DecorationImage(
          image: AssetImage(course.image),
          fit: BoxFit.cover, // Quan trọng: Giúp ảnh tràn viền
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      // Lớp phủ Gradient để chữ màu trắng nổi bật trên ảnh nền
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.8), // Đen mờ ở dưới
            ],
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end, // Đẩy chữ xuống dưới
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            color: Colors.white70,
                            size: 16,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            course.instructor,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Số lượng sinh viên nằm trong Chip nhỏ
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    course.students,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Course {
  final String title;
  final String instructor;
  final String students;
  final String image;

  Course({
    required this.title,
    required this.instructor,
    required this.students,
    required this.image,
  });
}
