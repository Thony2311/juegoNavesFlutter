/// Modelo que representa un enemigo
class Enemy {
  double x;
  double y;
  final double width;
  final double height;
  final String id;
  bool isActive;

  Enemy({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.id,
    this.isActive = true,
  });

  /// Mueve el enemigo hacia abajo
  void moveDown(double speed) {
    y += speed;
  }

  /// Verifica si el enemigo está fuera de la pantalla
  bool isOffScreen(double screenHeight) {
    return y > screenHeight;
  }

  /// Desactiva el enemigo
  void deactivate() {
    isActive = false;
  }

  /// Obtiene el centro X del enemigo
  double get centerX => x + width / 2;

  /// Obtiene el centro Y del enemigo
  double get centerY => y + height / 2;
}
