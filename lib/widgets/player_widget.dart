import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget que representa al jugador (nave)
class PlayerWidget extends StatelessWidget {
  final double x;
  final double y;
  final double width;
  final double height;

  const PlayerWidget({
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
        painter: _PlayerPainter(),
      ),
    );
  }
}

/// Painter personalizado para dibujar la nave del jugador
class _PlayerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppConstants.playerColor
      ..style = PaintingStyle.fill;

    // Dibuja la nave como un triángulo con detalles
    final path = Path()
      ..moveTo(size.width / 2, 0) // Punta superior
      ..lineTo(0, size.height) // Esquina inferior izquierda
      ..lineTo(size.width / 2, size.height * 0.85) // Centro inferior
      ..lineTo(size.width, size.height) // Esquina inferior derecha
      ..close();

    canvas.drawPath(path, paint);

    // Añade un brillo
    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final highlightPath = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width * 0.4, size.height * 0.5)
      ..lineTo(size.width / 2, size.height * 0.4)
      ..close();

    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
