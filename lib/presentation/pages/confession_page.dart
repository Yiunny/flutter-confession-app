import 'package:flutter/material.dart';
import '../controller/confession_controller.dart';
import '../widgets/typewriter_box.dart';
import '../widgets/runaway_button.dart';
import 'success_page.dart';

class ConfessionPage extends StatefulWidget {
  const ConfessionPage({Key? key}) : super(key: key);

  @override
  State<ConfessionPage> createState() => _ConfessionPageState();
}

class _ConfessionPageState extends State<ConfessionPage> {
  final ConfessionController _controller = ConfessionController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Lắng nghe sự thay đổi từ Controller để build lại màn hình
    _controller.addListener(() {
      setState(() {});
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 100),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.isAccepted) {
      return const SuccessPage();
    }

    return Scaffold(
      // Bọc toàn bộ body bằng SafeArea
      body: SafeArea(
        // Thêm một chút padding tổng thể để giao diện có không gian thở
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: TypewriterBox(text: _controller.displayedText),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Nút Tiếp tục
                    if (_controller.isFinishedTyping && !_controller.isLastMessage)
                      ElevatedButton(
                        onPressed: _controller.nextMessage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: const Text("Típpppppp", style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),

                    // Nút Đồng ý
                    if (_controller.isFinishedTyping && _controller.isLastMessage)
                      Padding(
                        padding: const EdgeInsets.only(right: 120.0),
                        child: ElevatedButton(
                          onPressed: _controller.acceptConfession,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pinkAccent,
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text("Đồng ý mòooo", style: TextStyle(fontSize: 18, color: Colors.white)),
                        ),
                      ),
                  ],
                ),
              ),

              // Nút Không
              if (_controller.isFinishedTyping && _controller.isLastMessage)
                const RunawayButton(),
            ],
          ),
        ),
      ),
    );
  }
}