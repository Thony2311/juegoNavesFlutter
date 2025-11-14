import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_constants.dart';
import '../controllers/game_controller.dart';
import '../widgets/player_widget.dart';
import '../widgets/enemy_widget.dart';
import '../widgets/bullet_widget.dart';
import '../widgets/game_hud.dart';
import 'game_over_screen.dart';

/// Pantalla principal del juego
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  void initState() {
    super.initState();
    // Inicializa el juego después de que el frame se haya renderizado
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final size = MediaQuery.of(context).size;
      final controller = context.read<GameController>();
      controller.initGame(size.width, size.height);
      controller.startGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<GameController>(
        builder: (context, controller, child) {
          // Si el juego terminó, navega a la pantalla de game over
          if (controller.gameState == GameState.gameOver) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const GameOverScreen(),
                ),
              );
            });
          }

          return GestureDetector(
            onPanUpdate: (details) {
              // Mueve el jugador según el gesto
              controller.movePlayer(
                details.localPosition.dx - AppConstants.playerWidth / 2,
                details.localPosition.dy - AppConstants.playerHeight / 2,
              );
            },
            onTapDown: (details) {
              // Dispara al tocar la pantalla
              controller.shoot();
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppConstants.backgroundColor,
                    AppConstants.backgroundColor.withBlue(40),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  // Fondo con estrellas
                  _buildStarfield(),
                  
                  // Jugador
                  if (controller.player != null)
                    PlayerWidget(
                      x: controller.player!.x,
                      y: controller.player!.y,
                      width: controller.player!.width,
                      height: controller.player!.height,
                    ),
                  
                  // Enemigos
                  ...controller.enemies.map((enemy) {
                    if (enemy.isActive) {
                      return EnemyWidget(
                        key: ValueKey(enemy.id),
                        x: enemy.x,
                        y: enemy.y,
                        width: enemy.width,
                        height: enemy.height,
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                  
                  // Balas
                  ...controller.bullets.map((bullet) {
                    if (bullet.isActive) {
                      return BulletWidget(
                        key: ValueKey(bullet.id),
                        x: bullet.x,
                        y: bullet.y,
                        width: bullet.width,
                        height: bullet.height,
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                  
                  // HUD
                  if (controller.player != null)
                    GameHUD(
                      lives: controller.player!.lives,
                      elapsedSeconds: controller.elapsedSeconds,
                    ),
                  
                  // Botón de pausa
                  Positioned(
                    top: 40,
                    right: 20,
                    child: IconButton(
                      icon: const Icon(
                        Icons.pause,
                        color: AppConstants.textColor,
                        size: 30,
                      ),
                      onPressed: () {
                        _showPauseDialog(context, controller);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Construye un campo de estrellas de fondo
  Widget _buildStarfield() {
    return CustomPaint(
      size: Size.infinite,
      painter: _StarfieldPainter(),
    );
  }

  /// Muestra el diálogo de pausa
  void _showPauseDialog(BuildContext context, GameController controller) {
    controller.pauseGame();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.backgroundColor.withOpacity(0.9),
        title: const Text(
          'PAUSA',
          style: TextStyle(
            color: AppConstants.primaryColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                controller.resumeGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryColor,
                foregroundColor: Colors.white, // Color del texto
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'CONTINUAR',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // Asegura que el texto sea blanco
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                controller.resetGame();
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.secondaryColor,
                foregroundColor: Colors.white, // Color del texto
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'SALIR',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // Asegura que el texto sea blanco
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Painter para dibujar un campo de estrellas
class _StarfieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    
    // Dibuja algunas estrellas aleatorias
    for (int i = 0; i < 100; i++) {
      final x = (i * 73.0) % size.width;
      final y = (i * 137.0) % size.height;
      final opacity = ((i * 47) % 100) / 100.0;
      
      paint.color = Colors.white.withOpacity(opacity * 0.5);
      canvas.drawCircle(Offset(x, y), 1.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
