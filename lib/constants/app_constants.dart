import 'package:flutter/material.dart';

/// Constantes de la aplicación
/// Contiene colores, dimensiones y configuración del juego
class AppConstants {
  // Colores de la aplicación
  static const Color backgroundColor = Color(0xFF0A0E27);
  static const Color primaryColor = Color(0xFF00D9FF);
  static const Color secondaryColor = Color(0xFFFF006E);
  static const Color accentColor = Color(0xFFFFBE0B);
  static const Color playerColor = Color(0xFF00F5FF);
  static const Color enemyColor = Color(0xFFFF006E);
  static const Color bulletColor = Color(0xFFFFBE0B);
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color heartColor = Color(0xFFFF0055);

  // Dimensiones del juego
  static const double playerWidth = 40.0;
  static const double playerHeight = 60.0;
  static const double enemyWidth = 40.0;
  static const double enemyHeight = 40.0;
  static const double bulletWidth = 5.0;
  static const double bulletHeight = 15.0;

  // Configuración del juego
  static const int initialLives = 3;
  static const double initialEnemySpeed = 2.0;
  static const double speedIncrement = 0.5;
  static const int speedIncrementInterval = 120; // 2 minutos en segundos
  static const double bulletSpeed = 8.0;
  static const double playerSpeed = 10.0;
  static const int enemySpawnInterval = 2000; // milisegundos
  static const int bulletCooldown = 500; // milisegundos

  // Firebase Collections
  static const String scoresCollection = 'scores';

  // SharedPreferences Keys
  static const String bestScoreKey = 'best_score';
  static const String lastPlayedKey = 'last_played';

  // Textos
  static const String appTitle = 'Batalla Espacial';
  static const String playButton = 'JUGAR';
  static const String exitButton = 'SALIR';
  static const String gameOverText = 'GAME OVER';
  static const String restartButton = 'REINTENTAR';
  static const String menuButton = 'MENÚ';
  static const String livesText = 'Vidas';
  static const String timeText = 'Tiempo';
  static const String bestScoreText = 'Mejor Tiempo';
  static const String currentScoreText = 'Tu Tiempo';
}
