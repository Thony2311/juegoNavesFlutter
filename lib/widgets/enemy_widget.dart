import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget que representa un enemigo
class EnemyWidget extends StatelessWidget {
  final double x;
  final double y;
  final double width;
  final double height;

  const EnemyWidget({
    super.key,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,
      top: y,
      child: CustomPaint(
        size: Size(width, height),
        painter: _EnemyPainter(),
      ),
    );
  }
}

/// Painter personalizado para dibujar enemigos
class _EnemyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppConstants.enemyColor
      ..style = PaintingStyle.fill;

    // Dibuja el enemigo como un hexágono
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height * 0.3)
      ..lineTo(size.width, size.height * 0.7)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(0, size.height * 0.7)
      ..lineTo(0, size.height * 0.3)
      ..close();

    canvas.drawPath(path, paint);

    // Añade un centro más oscuro
    final centerPaint = Paint()
      ..color = Colors.black.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.3,
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
