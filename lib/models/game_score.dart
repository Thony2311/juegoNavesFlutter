/// Modelo que representa el puntaje del juego
class GameScore {
  final String playerId;
  final int survivedTime; // tiempo en segundos
  final DateTime timestamp;
  final String? playerName;

  GameScore({
    required this.playerId,
    required this.survivedTime,
    required this.timestamp,
    this.playerName,
  });

  /// Convierte el modelo a un Map para Firebase
  Map<String, dynamic> toMap() {
    return {
      'playerId': playerId,
      'survivedTime': survivedTime,
      'timestamp': timestamp.toIso8601String(),
      'playerName': playerName,
    };
  }

  /// Crea un modelo desde un Map de Firebase
  factory GameScore.fromMap(Map<String, dynamic> map) {
    return GameScore(
      playerId: map['playerId'] as String,
      survivedTime: map['survivedTime'] as int,
      timestamp: DateTime.parse(map['timestamp'] as String),
      playerName: map['playerName'] as String?,
    );
  }

  /// Formatea el tiempo sobrevivido a MM:SS
  String getFormattedTime() {
    int minutes = survivedTime ~/ 60;
    int seconds = survivedTime % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Crea una copia del puntaje con valores modificados
  GameScore copyWith({
    String? playerId,
    int? survivedTime,
    DateTime? timestamp,
    String? playerName,
  }) {
    return GameScore(
      playerId: playerId ?? this.playerId,
      survivedTime: survivedTime ?? this.survivedTime,
      timestamp: timestamp ?? this.timestamp,
      playerName: playerName ?? this.playerName,
    );
  }
}
