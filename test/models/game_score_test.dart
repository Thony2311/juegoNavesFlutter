import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_parcial_2025/models/game_score.dart';

void main() {
  group('GameScore Model Tests', () {
    test('GameScore se crea con valores correctos', () {
      final now = DateTime.now();
      final score = GameScore(
        playerId: 'player1',
        survivedTime: 125,
        timestamp: now,
        playerName: 'Test Player',
      );

      expect(score.playerId, 'player1');
      expect(score.survivedTime, 125);
      expect(score.timestamp, now);
      expect(score.playerName, 'Test Player');
    });

    test('GameScore.toMap() convierte correctamente', () {
      final now = DateTime.now();
      final score = GameScore(
        playerId: 'player1',
        survivedTime: 125,
        timestamp: now,
        playerName: 'Test Player',
      );

      final map = score.toMap();

      expect(map['playerId'], 'player1');
      expect(map['survivedTime'], 125);
      expect(map['timestamp'], now.toIso8601String());
      expect(map['playerName'], 'Test Player');
    });

    test('GameScore.fromMap() convierte correctamente', () {
      final now = DateTime.now();
      final map = {
        'playerId': 'player1',
        'survivedTime': 125,
        'timestamp': now.toIso8601String(),
        'playerName': 'Test Player',
      };

      final score = GameScore.fromMap(map);

      expect(score.playerId, 'player1');
      expect(score.survivedTime, 125);
      expect(score.timestamp.toIso8601String(), now.toIso8601String());
      expect(score.playerName, 'Test Player');
    });

    test('GameScore.getFormattedTime() formatea correctamente', () {
      final score1 = GameScore(
        playerId: 'player1',
        survivedTime: 65, // 1:05
        timestamp: DateTime.now(),
      );

      final score2 = GameScore(
        playerId: 'player2',
        survivedTime: 125, // 2:05
        timestamp: DateTime.now(),
      );

      final score3 = GameScore(
        playerId: 'player3',
        survivedTime: 600, // 10:00
        timestamp: DateTime.now(),
      );

      expect(score1.getFormattedTime(), '01:05');
      expect(score2.getFormattedTime(), '02:05');
      expect(score3.getFormattedTime(), '10:00');
    });

    test('GameScore.copyWith funciona correctamente', () {
      final now = DateTime.now();
      final score = GameScore(
        playerId: 'player1',
        survivedTime: 125,
        timestamp: now,
        playerName: 'Test Player',
      );

      final newScore = score.copyWith(
        survivedTime: 200,
        playerName: 'New Name',
      );

      expect(newScore.survivedTime, 200);
      expect(newScore.playerName, 'New Name');
      expect(newScore.playerId, 'player1'); // No debe cambiar
      expect(score.survivedTime, 125); // El original no debe cambiar
    });

    test('GameScore funciona sin playerName opcional', () {
      final score = GameScore(
        playerId: 'player1',
        survivedTime: 125,
        timestamp: DateTime.now(),
      );

      expect(score.playerName, null);

      final map = score.toMap();
      expect(map['playerName'], null);
    });
  });
}
