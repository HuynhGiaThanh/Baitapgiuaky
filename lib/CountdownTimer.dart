import 'dart:async'; // Để dùng FontFeature
import 'package:flutter/material.dart';

class CountdownTimer extends StatefulWidget {
  const CountdownTimer({super.key});

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;

  // Biến quản lý trạng thái
  int _remain = 0; // Thời gian còn lại (giây)
  int _totalDuration = 1; // Tổng thời gian ban đầu (để tính %)
  bool _isRunning = false; // Trạng thái đang chạy hay dừng

  // Hủy Timer và Controller khi thoát màn hình để tránh rò rỉ bộ nhớ
  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  // Hàm bắt đầu đếm
  void _startTimer() {
    int inputTime = int.tryParse(_controller.text) ?? 0;

    // Validate: Không chạy nếu nhập số <= 0
    if (inputTime <= 0) return;

    _timer?.cancel(); // Hủy timer cũ nếu đang chạy

    setState(() {
      _remain = inputTime;
      _totalDuration = inputTime;
      _isRunning = true;
    });

    // Timer chạy mỗi 1 giây
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remain > 0) {
        setState(() {
          _remain--;
        });
      } else {
        // Hết giờ thì dừng
        timer.cancel();
        setState(() {
          _isRunning = false;
        });
        // Có thể thêm thông báo/rung chuông ở đây
      }
    });
  }

  // Hàm reset
  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _remain = 0;
      _totalDuration = 1; // Reset về 1 để tránh lỗi chia cho 0
      _isRunning = false;
      _controller.clear();
    });
  }

  // Hàm format giây thành HH:mm:ss
  String _formatDuration(int totalSeconds) {
    Duration duration = Duration(seconds: totalSeconds);
    int hours = duration.inHours;
    int minutes = duration.inMinutes % 60;
    int seconds = duration.inSeconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tính toán % tiến độ cho vòng tròn (từ 0.0 đến 1.0)
    double progress = _totalDuration > 0 ? (_remain / _totalDuration) : 0.0;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF141E30),
              Color(0xFF243B55),
            ], // Gradient màu tối (Dark Blue)
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const Text(
                  "ĐẾM NGƯỢC",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 50),

                // --- KHỐI HIỂN THỊ ĐỒNG HỒ ---
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Vòng tròn nền
                    SizedBox(
                      width: 260,
                      height: 260,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 18,
                        color: Colors.white.withOpacity(0.05),
                      ),
                    ),
                    // Vòng tròn tiến độ
                    SizedBox(
                      width: 260,
                      height: 260,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 18,
                        strokeCap: StrokeCap.round,
                        // Đổi màu: Dưới 20% chuyển sang đỏ, còn lại là xanh ngọc
                        color: progress < 0.2 && _remain > 0
                            ? Colors.redAccent
                            : Colors.tealAccent,
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    // Số giờ ở giữa
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatDuration(_remain),
                          style: const TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            // Giữ cố định độ rộng của số để không bị giật
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                        Text(
                          _isRunning ? "Đang chạy..." : "Sẵn sàng",
                          style: TextStyle(
                            color: _isRunning ? Colors.tealAccent : Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 60),

                // --- Ô NHẬP LIỆU ---
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    hintText: "Nhập số giây (vd: 60)",
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                ),

                const SizedBox(height: 30),

                // --- CÁC NÚT BẤM ---
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _startTimer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent,
                          foregroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "BẮT ĐẦU",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _resetTimer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white10,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "ĐẶT LẠI",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
