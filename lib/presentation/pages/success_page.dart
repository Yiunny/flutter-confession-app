import 'package:flutter/material.dart';
import 'love_tree_page.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Hehehe cẻm ưn bé iu đã chọn ở bên anhhhh >< ❤️",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFFC2185B)),
            ),
            const SizedBox(height: 30),
            Image.network(
              "https://media3.giphy.com/media/v1.Y2lkPTc5MGI3NjExZDFud2NpMXR3ZDk5MDRjOTA1a253NjltaHNubjV6anlsODM1Y3RyMiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3q4RQY6Y8C4UpClP4U/giphy.gif",
              width: 300,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 50),

            // Nút đi tới trang cây tình yêu
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoveTreePage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text("H thì ik zới anh nèo~", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
