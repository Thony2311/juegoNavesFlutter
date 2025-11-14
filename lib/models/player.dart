/// Modelo que representa al jugador
class Player {
  double x;
  double y;
  final double width;
  final double height;
  int lives;

  Player({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.lives,
  });

  /// Mueve el jugador a la posición especificada
  void moveTo(double newX, double newY) {
    x = newX;
    y = newY;
  }

  /// Reduce las vidas del jugador
  void loseLife() {
    if (lives > 0) {
      lives--;
    }
  }

  /// Verifica si el jugador está vivo
  bool isAlive() {
    return lives > 0;
  }

  /// Obtiene el centro X del jugador
  double get centerX => x + width / 2;

  /// Obtiene el centro Y del jugador
  double get centerY => y + height / 2;

  /// Crea una copia del jugador con valores modificados
  Player copyWith({
    double? x,
    double? y,
    double? width,
    double? height,
    int? lives,
  }) {
    return Player(
      x: x ?? this.x,
      y: y ?? this.y,
      width: width ?? this.width,
      height: height ?? this.height,
      lives: lives ?? this.lives,
    );
  }
}
