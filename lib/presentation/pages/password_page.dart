import 'package:flutter/material.dart';
import 'confession_page.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({Key? key}) : super(key: key);

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = "";

  // BẠN THAY ĐỔI MẬT KHẨU Ở ĐÂY NHÉ (Ví dụ: ngày kỷ niệm, tên thân mật, v.v.)
  final String _correctPassword = "minlacuaanh";

  void _checkPassword() {
    if (_passwordController.text == _correctPassword) {
      // Nhập đúng: Chuyển sang màn hình Confession và xóa màn hình Password khỏi lịch sử (không cho back lại)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ConfessionPage()),
      );
    } else {
      // Nhập sai: Hiện cảnh báo dễ thương
      setState(() {
        _errorMessage = "Bạn là ai, mik k bik bạn 🥺";
      });
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E1),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon ổ khóa trái tim
                const Icon(
                  Icons.lock_person_rounded,
                  size: 80,
                  color: Color(0xFFC2185B),
                ),
                const SizedBox(height: 20),

                const Text(
                  "Khu vực dành riêng cho ngoại lệ của tui :3",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC2185B),
                  ),
                ),
                const SizedBox(height: 30),

                // Ô nhập mật khẩu
                TextField(
                  controller: _passwordController,
                  obscureText: true, // Ẩn ký tự thành dấu chấm
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Color(0xFFC2185B)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Nhập mật khẩu ik nèo...",
                    hintStyle: TextStyle(color: Colors.pink.withOpacity(0.5)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),

                // Hiển thị dòng lỗi nếu nhập sai
                if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),

                const SizedBox(height: 30),

                // Nút Mở khóa
                ElevatedButton(
                  onPressed: _checkPassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    "Zô nèooo ):33",
                    style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}