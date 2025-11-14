/// Modelo que representa una bala
class Bullet {
  double x;
  double y;
  final double width;
  final double height;
  final String id;
  bool isActive;

  Bullet({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.id,
    this.isActive = true,
  });

  /// Mueve la bala hacia arriba
  void moveUp(double speed) {
    y -= speed;
  }

  /// Verifica si la bala está fuera de la pantalla
  bool isOffScreen() {
    return y < 0;
  }

  /// Desactiva la bala
  void deactivate() {
    isActive = false;
  }

  /// Obtiene el centro X de la bala
  double get centerX => x + width / 2;

  /// Obtiene el centro Y de la bala
  double get centerY => y + height / 2;
}
