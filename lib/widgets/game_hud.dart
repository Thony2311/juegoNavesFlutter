import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget que muestra el HUD (información del juego)
class GameHUD extends StatelessWidget {
  final int lives;
  final int elapsedSeconds;

  const GameHUD({
    super.key,
    required this.lives,
    required this.elapsedSeconds,
  });

  /// Formatea el tiempo en MM:SS
  String _formatTime() {
    int minutes = elapsedSeconds ~/ 60;
    int seconds = elapsedSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      left: 20,
      right: 80, // Espacio para el botón de pausa
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Vidas
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppConstants.primaryColor.withOpacity(0.5),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.favorite,
                  color: AppConstants.heartColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'x $lives',
                  style: const TextStyle(
                    color: AppConstants.textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // Tiempo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppConstants.accentColor.withOpacity(0.5),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.timer,
                  color: AppConstants.accentColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  _formatTime(),
                  style: const TextStyle(
                    color: AppConstants.textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
