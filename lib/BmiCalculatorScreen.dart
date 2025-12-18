import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  double? bmi;
  String classification = "";
  final _formKey = GlobalKey<FormState>();

  // Hàm tiện ích để lấy màu dựa trên kết quả BMI
  Color _getResultColor() {
    if (bmi == null) return Colors.grey;
    if (bmi! < 18.5) return Colors.blueAccent; // Thiếu cân
    if (bmi! >= 18.5 && bmi! <= 24.9) return Colors.green; // Bình thường
    if (bmi! >= 25 && bmi! <= 29.9) return Colors.orangeAccent; // Thừa cân
    return Colors.redAccent; // Béo phì
  }

  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      // Thay thế dấu phẩy bằng dấu chấm nếu người dùng nhập sai định dạng số
      String heightStr = heightController.text.replaceAll(',', '.');
      String weightStr = weightController.text.replaceAll(',', '.');

      double height = double.parse(heightStr);
      double weight = double.parse(weightStr);

      // Đảm bảo chiều cao không quá nhỏ (tránh lỗi chia cho 0 hoặc kết quả vô lý)
      if (height <= 0) return;

      double result = weight / (height * height);

      String type = "";
      if (result < 18.5) {
        type = "Thiếu cân";
      } else if (result >= 18.5 && result <= 24.9) {
        type = "Bình thường";
      } else if (result >= 25 && result <= 29.9) {
        type = "Thừa cân";
      } else {
        type = "Béo phì";
      }

      setState(() {
        bmi = result;
        classification = type;
      });

      FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Định nghĩa bảng màu chính
    const Color primaryColor = Color(0xFF009688); // Màu Teal đậm hơn một chút
    const Color BackgroundColor = Color(0xFFF0F2F5);

    return Scaffold(
      backgroundColor: BackgroundColor,
      appBar: AppBar(
        title: const Text(
          "Tính chỉ số BMI",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Phần 1: Thẻ nhập liệu
                Card(
                  elevation: 4,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      children: [
                        const Text(
                          "Nhập thông tin cơ thể",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 25),
                        _buildCustomTextField(
                          controller: heightController,
                          label: "Chiều cao",
                          icon: Icons.height_rounded,
                          suffix: "m",
                          validatorMsg: "Vui lòng nhập chiều cao hợp lệ",
                        ),
                        const SizedBox(height: 20),
                        _buildCustomTextField(
                          controller: weightController,
                          label: "Cân nặng",
                          icon: Icons.monitor_weight_rounded,
                          suffix: "kg",
                          validatorMsg: "Vui lòng nhập cân nặng hợp lệ",
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Phần 2: Nút tính toán
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(
                      colors: [primaryColor, Color(0xFF4DB6AC)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _calculateBMI,
                    icon: const Icon(Icons.calculate_rounded, size: 28),
                    label: const Text(
                      "Tính BMI Ngay",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Phần 3: Hiển thị kết quả
                if (bmi != null) _buildResultCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget con để xây dựng ô nhập liệu tùy chỉnh
  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String suffix,
    required String validatorMsg,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF009688)),
        suffixText: suffix,
        suffixStyle: const TextStyle(fontWeight: FontWeight.bold),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF009688), width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return validatorMsg;
        }
        // Hỗ trợ cả dấu chấm và phẩy khi validate
        String normalizedValue = value.replaceAll(',', '.');
        if (double.tryParse(normalizedValue) == null) {
          return "Phải là số";
        }
        return null;
      },
    );
  }

  // Widget con hiển thị kết quả
  Widget _buildResultCard() {
    Color resultColor = _getResultColor();
    return Column(
      children: [
        const Text(
          "KẾT QUẢ CỦA BẠN",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: resultColor.withOpacity(0.3), width: 2),
            boxShadow: [
              BoxShadow(
                color: resultColor.withOpacity(0.15),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                bmi!.toStringAsFixed(1), // Chỉ lấy 1 số thập phân cho gọn
                style: TextStyle(
                  color: resultColor,
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              const Text(
                "BMI",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: resultColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  classification.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              // Thanh hiển thị trực quan (Visual Bar)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  height: 12,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 185,
                        child: Container(color: Colors.blueAccent),
                      ), // < 18.5
                      Expanded(
                        flex: 64,
                        child: Container(color: Colors.green),
                      ), // 18.5 - 24.9
                      Expanded(
                        flex: 50,
                        child: Container(color: Colors.orangeAccent),
                      ), // 25 - 29.9
                      Expanded(
                        flex: 100,
                        child: Container(color: Colors.redAccent),
                      ), // > 30
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Thiếu cân",
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    Text(
                      "Bình thường",
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    Text(
                      "Béo phì",
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
