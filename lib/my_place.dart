import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }
}

Widget myBody() {
  // Bọc Column bằng SingleChildScrollView để cho phép cuộn
  return SingleChildScrollView(
    child: Column(children: [block1(), block2(), block3(), block4()]),
  );
}

Widget block1() {
  var src =
      "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSwoeVQRFlebggYiI_UhrchiiDtsN8P2yLqr9LFnfuUrt1JlugLRcXp07_mu4hZzhsa8-IgEOKR0_DcjcCltkM_4IPX4Ylo_nPAH3jGqC5SrTtRz-6YUb_1K4bgLbOwdlIMrbpLe=s680-w680-h510-rw";
  return Image.network(src);
}

Widget block2() {
  return Padding(
    padding: const EdgeInsets.all(18.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Chùa Thiên Mụ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "phường Kim Long, thành phố Huế",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
        Row(children: [Icon(Icons.star), Text("41")]),
      ],
    ),
  );
}

Widget block3() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(children: [Icon(Icons.call), Text("CALL")]),
      Column(children: [Icon(Icons.directions), Text("DIRECT")]),
      Column(children: [Icon(Icons.share), Text("SHARE")]),
    ],
  );
}

Widget block4() {
  var str =
      "Chùa Thiên Mụ (chùa Linh Mụ) là một trong những ngôi chùa Huế lâu đời và cũng là địa điểm du lịch Huế nổi tiếng mà du khách không thể bỏ lỡ khi ghé thăm vùng đất Cố đô. Vị trí chùa Thiên Mụ nằm trên đồi Hà Khê, phía tả ngạn sông Hương thơ mộng, hiền hòa. Được xây dựng từ năm 1601 dưới thời chúa Nguyễn Hoàng, ngôi chùa cổ kính này là biểu tượng văn hóa, tâm linh và thắng cảnh bậc nhất đất Cố đô.";
  return Padding(padding: const EdgeInsets.all(8.0), child: Text(str));
}
