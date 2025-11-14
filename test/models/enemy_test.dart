import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_parcial_2025/models/enemy.dart';
import 'package:flutter_parcial_2025/constants/app_constants.dart';

void main() {
  group('Enemy Model Tests', () {
    test('Enemy se crea con valores correctos', () {
      final enemy = Enemy(
        x: 50,
        y: 0,
        width: AppConstants.enemyWidth,
        height: AppConstants.enemyHeight,
        id: 'enemy1',
      );

      expect(enemy.x, 50);
      expect(enemy.y, 0);
      expect(enemy.isActive, true);
      expect(enemy.id, 'enemy1');
    });

    test('Enemy se mueve hacia abajo correctamente', () {
      final enemy = Enemy(
        x: 50,
        y: 0,
        width: AppConstants.enemyWidth,
        height: AppConstants.enemyHeight,
        id: 'enemy1',
      );

      enemy.moveDown(5);
      expect(enemy.y, 5);

      enemy.moveDown(10);
      expect(enemy.y, 15);
    });

    test('Enemy.isOffScreen() funciona correctamente', () {
      final enemy = Enemy(
        x: 50,
        y: 500,
        width: AppConstants.enemyWidth,
        height: AppConstants.enemyHeight,
        id: 'enemy1',
      );

      expect(enemy.isOffScreen(600), false);
      expect(enemy.isOffScreen(400), true);
    });

    test('Enemy se desactiva correctamente', () {
      final enemy = Enemy(
        x: 50,
        y: 0,
        width: AppConstants.enemyWidth,
        height: AppConstants.enemyHeight,
        id: 'enemy1',
      );

      expect(enemy.isActive, true);
      enemy.deactivate();
      expect(enemy.isActive, false);
    });

    test('Enemy.centerX y centerY calculan correctamente', () {
      final enemy = Enemy(
        x: 100,
        y: 200,
        width: 40,
        height: 40,
        id: 'enemy1',
      );

      expect(enemy.centerX, 120); // 100 + 40/2
      expect(enemy.centerY, 220); // 200 + 40/2
    });
  });
}
