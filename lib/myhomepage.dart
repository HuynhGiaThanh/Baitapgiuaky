import 'package:flutter/material.dart';

// 1. WIDGET MYHOMEPAGE
class Myhomepage extends StatelessWidget {
  const Myhomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Xung quanh vị trí hiện tại',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Center(
            child: Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Text(
                '23 thg 10 – 24 thg 10',
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(child: myBody()),
    );
  }
}

// 2. HÀM MYBODY (ĐÃ CẬP NHẬT LINK ẢNH ONLINE)
Widget myBody() {
  final List<Map<String, dynamic>> hotelData = [
    {
      // Link ảnh 1
      "imageUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-XmcWGnFeqpzdP5JQ5tzr-u25P7K8OrxNTQ&s",
      "title": "Hill Boutique",
      "rating": "9.5",
      "reviewText": "Xuất sắc",
      "reviewCount": 45,
      "location": "Huế · Cách ban 0.6km",
      "roomInfo": "1 suite riêng tư: 1 giường",
      "price": 109,
      "tag": "Bao bữa sáng",
    },
    {
      // Link ảnh 2
      "imageUrl":
          "https://decoxdesign.com/upload/images/hotel-caitilin-1952m2-phong-ngu-01-decox-design.jpg",
      "title": "An Nam Hue Boutique",
      "rating": "9.2",
      "reviewText": "Xuất sắc",
      "reviewCount": 34,
      "location": "Cự Chinh · Cách ban 0.9km",
      "roomInfo": "1 phòng khách sạn: 1 giường",
      "price": 20,
      "tag": "Bao bữa sáng",
    },
    {
      // Link ảnh 3
      "imageUrl":
          "https://dimg04.c-ctrip.com/images/0M71k1200094tcd256ACE_Q60.jpg_.webp",
      "title": "Huế Jade Hill Villa",
      "rating": "8.0",
      "reviewText": "Rất tốt",
      "reviewCount": 1,
      "location": "Cự Chinh · Cách ban 1.3km",
      "roomInfo":
          "1 biệt thự nguyên căn - 1.000 m²: 4 giường · 3 phòng ngủ · 1 phòng khách · 3 phòng tắm",
      "price": 285,
      "tag": null,
      "managerInfo": "Được quản lý bởi một host cá nhân",
      "specialNoteRed": "chỉ còn 1 căn với giá này trên Booking.com",
    },
  ];

  return Center(
    child: Container(
      constraints: const BoxConstraints(maxWidth: 1000),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // THANH LỌC
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 16.0,
            ),
            child: Row(
              children: [
                Text(
                  '${hotelData.length} chỗ nghỉ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(flex: 1),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.swap_vert, color: Colors.black),
                  label: const Text(
                    'Sắp xếp',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(width: 16),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list, color: Colors.black),
                  label: const Text(
                    'Lọc',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(width: 16),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.map_outlined, color: Colors.black),
                  label: const Text(
                    'Bản đồ',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),

          // DANH SÁCH KHÁCH SẠN
          Expanded(
            child: ListView.builder(
              itemCount: hotelData.length,
              itemBuilder: (context, index) {
                final hotel = hotelData[index];
                return HotelCardItem(
                  imageUrl: hotel['imageUrl']!,
                  title: hotel['title']!,
                  rating: hotel['rating']!,
                  reviewText: hotel['reviewText']!,
                  reviewCount: hotel['reviewCount']!,
                  location: hotel['location']!,
                  roomInfo: hotel['roomInfo']!,
                  price: hotel['price']!,
                  tag: hotel['tag'],
                  managerInfo: hotel['managerInfo'],
                  specialNoteRed: hotel['specialNoteRed'],
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

// === 3. WIDGET THẺ KHÁCH SẠN ===
class HotelCardItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String rating;
  final String reviewText;
  final int reviewCount;
  final String location;
  final String roomInfo;
  final int price;
  final String? tag;
  final String? managerInfo;
  final String? specialNoteRed;

  const HotelCardItem({
    super.key, // Dùng super.key cho ngắn gọn
    required this.imageUrl,
    required this.title,
    required this.rating,
    required this.reviewText,
    required this.reviewCount,
    required this.location,
    required this.roomInfo,
    required this.price,
    this.tag,
    this.managerInfo,
    this.specialNoteRed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(),
            _buildInfoSection(),
            _buildPriceSection(),
          ],
        ),
      ),
    );
  }

  // Widget hiển thị ảnh (ĐÃ ĐỔI SANG IMAGE.NETWORK)
  Widget _buildImageSection() {
    return Container(
      padding: const EdgeInsets.all(12.0),
      child: SizedBox(
        width: 140, // Giảm chiều rộng một chút cho cân đối mobile
        child: Stack(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4.0),
              ),
              clipBehavior: Clip.antiAlias,
              // --- QUAN TRỌNG: Dùng Image.network để load link online ---
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                height: 180,
                width: 140,
                // Xử lý khi link ảnh bị lỗi hoặc đang tải
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: Colors.grey,
                      size: 40,
                    ),
                  );
                },
              ),
            ),

            if (tag != null)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E8A3E),
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: Text(
                    tag!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                    vertical: 3.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF003399),
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: Text(
                    rating,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '$reviewText · $reviewCount đánh giá',
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  color: Colors.grey,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (managerInfo != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  managerInfo!,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.bed_outlined, color: Colors.grey, size: 14),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    roomInfo,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection() {
    return Container(
      width: 100, // Thu nhỏ cột giá lại chút cho đẹp
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          IconButton(
            icon: Icon(
              Icons.favorite_border,
              color: Colors.grey[700],
              size: 20,
            ),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const Spacer(),
          Text(
            'US\$$price',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          const Text(
            'Đã bao gồm thuế',
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 10, color: Colors.black54),
          ),
          if (specialNoteRed != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                specialNoteRed!,
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 10, color: Colors.red[700]),
              ),
            ),
        ],
      ),
    );
  }
}
