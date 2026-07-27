import 'dart:math';
import 'package:flutter/material.dart';

class RunawayButton extends StatefulWidget {
  const RunawayButton({Key? key}) : super(key: key);

  @override
  State<RunawayButton> createState() => _RunawayButtonState();
}

class _RunawayButtonState extends State<RunawayButton> {
  double? x;
  double? y;
  bool isFirstTime = true;

  void _moveButton() {
    final size = MediaQuery.of(context).size;
    final random = Random();

    setState(() {
      x = random.nextDouble() * (size.width - 100);
      y = random.nextDouble() * (size.height - 100);
      isFirstTime = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Vị trí mặc định ban đầu nằm cạnh nút Đồng ý
    if (isFirstTime) {
      final size = MediaQuery.of(context).size;
      x = size.width / 2 + 20;
      y = size.height / 2 + 150;
    }

    return Positioned(
      left: x,
      top: y,
      child: Listener(
        onPointerDown: (_) => _moveButton(),
        onPointerHover: (_) => _moveButton(),
        child: ElevatedButton(
          onPressed: () {}, // Không thể bấm
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[400],
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Text(
            "Hem :3",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}