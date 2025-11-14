import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_parcial_2025/models/bullet.dart';
import 'package:flutter_parcial_2025/constants/app_constants.dart';

void main() {
  group('Bullet Model Tests', () {
    test('Bullet se crea con valores correctos', () {
      final bullet = Bullet(
        x: 100,
        y: 300,
        width: AppConstants.bulletWidth,
        height: AppConstants.bulletHeight,
        id: 'bullet1',
      );

      expect(bullet.x, 100);
      expect(bullet.y, 300);
      expect(bullet.isActive, true);
      expect(bullet.id, 'bullet1');
    });

    test('Bullet se mueve hacia arriba correctamente', () {
      final bullet = Bullet(
        x: 100,
        y: 300,
        width: AppConstants.bulletWidth,
        height: AppConstants.bulletHeight,
        id: 'bullet1',
      );

      bullet.moveUp(5);
      expect(bullet.y, 295);

      bullet.moveUp(10);
      expect(bullet.y, 285);
    });

    test('Bullet.isOffScreen() funciona correctamente', () {
      final bullet1 = Bullet(
        x: 100,
        y: 10,
        width: AppConstants.bulletWidth,
        height: AppConstants.bulletHeight,
        id: 'bullet1',
      );

      final bullet2 = Bullet(
        x: 100,
        y: -5,
        width: AppConstants.bulletWidth,
        height: AppConstants.bulletHeight,
        id: 'bullet2',
      );

      expect(bullet1.isOffScreen(), false);
      expect(bullet2.isOffScreen(), true);
    });

    test('Bullet se desactiva correctamente', () {
      final bullet = Bullet(
        x: 100,
        y: 300,
        width: AppConstants.bulletWidth,
        height: AppConstants.bulletHeight,
        id: 'bullet1',
      );

      expect(bullet.isActive, true);
      bullet.deactivate();
      expect(bullet.isActive, false);
    });

    test('Bullet.centerX y centerY calculan correctamente', () {
      final bullet = Bullet(
        x: 100,
        y: 200,
        width: 5,
        height: 15,
        id: 'bullet1',
      );

      expect(bullet.centerX, 102.5); // 100 + 5/2
      expect(bullet.centerY, 207.5); // 200 + 15/2
    });
  });
}
