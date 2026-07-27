import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class LoveTreePage extends StatefulWidget {
  const LoveTreePage({Key? key}) : super(key: key);

  @override
  State<LoveTreePage> createState() => _LoveTreePageState();
}

class _LoveTreePageState extends State<LoveTreePage> with TickerProviderStateMixin {
  late AnimationController _treeController;
  late AnimationController _heartController;
  late AnimationController _textController;
  late AnimationController _fallingController; // Controller cho Particle System

  Timer? _clockTimer;
  Duration _timeInLove = Duration.zero;
  double _particleTime = 0; // Biến thời gian chạy liên tục cho hiệu ứng rơi

  final DateTime startDate = DateTime(2024, 7, 28, 0, 0, 0);

  @override
  void initState() {
    super.initState();

    _treeController = AnimationController(vsync: this, duration: const Duration(seconds: 4));
    _heartController = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _textController = AnimationController(vsync: this, duration: const Duration(seconds: 1));

    // Vòng lặp vĩnh viễn cho hạt rơi
    _fallingController = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _fallingController.addListener(() {
      setState(() {
        _particleTime += 0.016; // Tương đương 60fps
      });
    });

    _startClock();

    // Chuỗi Script kích hoạt tuần tự: Cây -> Tim nở -> Chữ -> Tim rơi
    _treeController.forward().then((_) {
      _heartController.forward().then((_) {
        _textController.forward().then((_) {
          _fallingController.repeat(); // Bắt đầu rơi vĩnh viễn
        });
      });
    });
  }

  void _startClock() {
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeInLove = DateTime.now().difference(startDate);
      });
    });
    _timeInLove = DateTime.now().difference(startDate);
  }

  @override
  void dispose() {
    _treeController.dispose();
    _heartController.dispose();
    _textController.dispose();
    _fallingController.dispose();
    _clockTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E1),
      body: SafeArea(
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([_treeController, _heartController]),
              builder: (context, child) {
                return CustomPaint(
                  size: Size.infinite,
                  painter: TreePainter(
                    treeProgress: _treeController.value,
                    heartProgress: _heartController.value,
                    fallingTime: _particleTime,
                  ),
                );
              },
            ),

            Align(
              alignment: const Alignment(0, -0.7),
              child: FadeTransition(
                opacity: _textController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Mik ik cùng nhau được từng đay òi đóaaaaa!!!(bé mún thì cứ ấn trở về để xem lại nóa vẽ nhe nóa hăm tắt app âu ;33)",
                      style: TextStyle(fontSize: 20, color: Color(0xFFC2185B), fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.pink.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            "${_timeInLove.inDays} Ngày",
                            style: const TextStyle(fontSize: 36, color: Colors.pink, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "${_timeInLove.inHours % 24} Giờ : ${_timeInLove.inMinutes % 60} Phút : ${_timeInLove.inSeconds % 60} Giây",
                            style: const TextStyle(fontSize: 20, color: Colors.pinkAccent, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TreePainter extends CustomPainter {
  final double treeProgress;
  final double heartProgress;
  final double fallingTime; // Trục thời gian cho Particle System

  final Random rnd = Random(42);
  final int maxDepth = 7; // Giảm xuống 7 tầng để cây bớt dày và tràn

  TreePainter({
    required this.treeProgress,
    required this.heartProgress,
    required this.fallingTime,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6D4C41)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final startOffset = Offset(size.width / 2, size.height - 20);

    // Gắn chiều dài cành phụ thuộc vào % chiều cao màn hình để tránh tràn
    double initialLength = size.height * 0.16;

    _drawBranch(canvas, startOffset, -pi / 2, initialLength, maxDepth, paint);

    // Kích hoạt Hệ thống Hạt (Particle System) khi cây đã nở xong
    if (fallingTime > 0) {
      _drawFallingHearts(canvas, size);
    }
  }

  void _drawBranch(Canvas canvas, Offset start, double angle, double length, int depth, Paint paint) {
    double progressValue = treeProgress * maxDepth;
    double localGrowth = (progressValue - (maxDepth - depth)).clamp(0.0, 1.0);

    if (localGrowth <= 0) return;

    double currentAngle = angle + (rnd.nextDouble() * 0.1 - 0.05);
    final end = Offset(
      start.dx + (length * localGrowth) * cos(currentAngle),
      start.dy + (length * localGrowth) * sin(currentAngle),
    );

    paint.strokeWidth = (depth * 1.5).clamp(1.0, 12.0);
    canvas.drawLine(start, end, paint);

    if (depth > 1) {
      if (localGrowth == 1.0) {
        double splitAngle = pi / 6 + (rnd.nextDouble() * 0.1);
        _drawBranch(canvas, end, currentAngle - splitAngle, length * 0.72, depth - 1, paint);
        _drawBranch(canvas, end, currentAngle + splitAngle, length * 0.72, depth - 1, paint);
      }
    } else {
      if (localGrowth == 1.0 && heartProgress > 0) {
        _spawnHearts(canvas, end);
      }
    }
  }

  void _spawnHearts(Canvas canvas, Offset branchEnd) {
    int heartCount = rnd.nextInt(2) + 1;
    final heartPaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < heartCount; i++) {
      double offsetX = rnd.nextDouble() * 40 - 20;
      double offsetY = rnd.nextDouble() * 40 - 20;
      Offset spawnPos = Offset(branchEnd.dx + offsetX, branchEnd.dy + offsetY);

      double delay = rnd.nextDouble() * 0.6;
      double heartScale = ((heartProgress - delay) / 0.4).clamp(0.0, 1.0);

      if (heartScale > 0) {
        double bouncyScale = Curves.easeOutBack.transform(heartScale);
        heartPaint.color = rnd.nextBool() ? Colors.pinkAccent : const Color(0xFFE91E63);
        _drawHeartShape(canvas, spawnPos, 12 * bouncyScale, heartPaint);
      }
    }
  }

  // --- HỆ THỐNG PARTICLE: HOA ANH ĐÀO RƠI ---
  void _drawFallingHearts(Canvas canvas, Size size) {
    final particlePaint = Paint()..style = PaintingStyle.fill;

    // Spawn 35 hạt rơi liên tục
    for (int i = 0; i < 35; i++) {
      // Dùng hạt giống độc lập cho từng particle để chúng có quỹ đạo riêng
      Random pRnd = Random(100 + i);

      double startX = pRnd.nextDouble() * size.width;
      double speedY = pRnd.nextDouble() * 30 + 30; // Tốc độ rơi ngẫu nhiên
      double heartSize = pRnd.nextDouble() * 6 + 4; // Kích thước ngẫu nhiên
      double driftSpeed = pRnd.nextDouble() * 1.5 + 0.5; // Tốc độ đung đưa
      double phase = pRnd.nextDouble() * pi * 2; // Góc lệch ban đầu của Sin
      double initialY = pRnd.nextDouble() * size.height; // Tọa độ mọc ban đầu

      // Tính toán vị trí Y. Dùng phép chia lấy dư (%) để particle chạm đáy sẽ loop lại lên đỉnh
      double currentY = (initialY + fallingTime * speedY) % (size.height + 50) - 20;

      // Tính toán vị trí X đung đưa theo hàm Lượng giác
      double currentX = startX + sin(fallingTime * driftSpeed + phase) * 35;

      // Làm hạt rơi có độ trong suốt nhẹ để làm nền
      particlePaint.color = pRnd.nextBool()
          ? Colors.pinkAccent.withOpacity(0.6)
          : Colors.pink.withOpacity(0.6);

      _drawHeartShape(canvas, Offset(currentX, currentY), heartSize, particlePaint);
    }
  }

  void _drawHeartShape(Canvas canvas, Offset center, double size, Paint paint) {
    if (size <= 0) return;
    final path = Path();
    path.moveTo(center.dx, center.dy + size / 3);
    path.cubicTo(
        center.dx - size, center.dy - size / 1.5,
        center.dx - size / 2, center.dy - size,
        center.dx, center.dy - size / 2.5);
    path.cubicTo(
        center.dx + size / 2, center.dy - size,
        center.dx + size, center.dy - size / 1.5,
        center.dx, center.dy + size / 3);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant TreePainter oldDelegate) {
    return true; // Ép vẽ lại liên tục để phục vụ Particle System
  }
}