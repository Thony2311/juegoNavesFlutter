import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_parcial_2025/models/player.dart';
import 'package:flutter_parcial_2025/constants/app_constants.dart';

void main() {
  group('Player Model Tests', () {
    test('Player se crea con valores correctos', () {
      final player = Player(
        x: 100,
        y: 200,
        width: AppConstants.playerWidth,
        height: AppConstants.playerHeight,
        lives: AppConstants.initialLives,
      );

      expect(player.x, 100);
      expect(player.y, 200);
      expect(player.width, AppConstants.playerWidth);
      expect(player.height, AppConstants.playerHeight);
      expect(player.lives, AppConstants.initialLives);
    });

    test('Player se mueve correctamente', () {
      final player = Player(
        x: 100,
        y: 200,
        width: AppConstants.playerWidth,
        height: AppConstants.playerHeight,
        lives: AppConstants.initialLives,
      );

      player.moveTo(150, 250);

      expect(player.x, 150);
      expect(player.y, 250);
    });

    test('Player pierde vida correctamente', () {
      final player = Player(
        x: 100,
        y: 200,
        width: AppConstants.playerWidth,
        height: AppConstants.playerHeight,
        lives: 3,
      );

      expect(player.lives, 3);
      player.loseLife();
      expect(player.lives, 2);
      player.loseLife();
      expect(player.lives, 1);
      player.loseLife();
      expect(player.lives, 0);
      player.loseLife();
      expect(player.lives, 0); // No debe bajar de 0
    });

    test('Player.isAlive() retorna correcto', () {
      final player = Player(
        x: 100,
        y: 200,
        width: AppConstants.playerWidth,
        height: AppConstants.playerHeight,
        lives: 1,
      );

      expect(player.isAlive(), true);
      player.loseLife();
      expect(player.isAlive(), false);
    });

    test('Player.centerX y centerY calculan correctamente', () {
      final player = Player(
        x: 100,
        y: 200,
        width: 40,
        height: 60,
        lives: 3,
      );

      expect(player.centerX, 120); // 100 + 40/2
      expect(player.centerY, 230); // 200 + 60/2
    });

    test('Player.copyWith funciona correctamente', () {
      final player = Player(
        x: 100,
        y: 200,
        width: 40,
        height: 60,
        lives: 3,
      );

      final newPlayer = player.copyWith(x: 150, lives: 2);

      expect(newPlayer.x, 150);
      expect(newPlayer.y, 200);
      expect(newPlayer.lives, 2);
      expect(player.x, 100); // El original no debe cambiar
      expect(player.lives, 3);
    });
  });
}
