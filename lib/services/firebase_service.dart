import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_constants.dart';
import '../models/game_score.dart';

/// Servicio para manejar operaciones con Firebase
class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Guarda un puntaje en Firebase
  Future<bool> saveScore(GameScore score) async {
    try {
      await _firestore
          .collection(AppConstants.scoresCollection)
          .add(score.toMap());
      return true;
    } catch (e) {
      print('Error guardando puntaje en Firebase: $e');
      return false;
    }
  }

  /// Obtiene los mejores puntajes (top 10)
  Future<List<GameScore>> getTopScores({int limit = 10}) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.scoresCollection)
          .orderBy('survivedTime', descending: true)
          .limit(limit)
          .get();

      return querySnapshot.docs
          .map((doc) => GameScore.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error obteniendo mejores puntajes: $e');
      return [];
    }
  }

  /// Obtiene los puntajes de un jugador específico
  Future<List<GameScore>> getPlayerScores(String playerId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.scoresCollection)
          .where('playerId', isEqualTo: playerId)
          .orderBy('survivedTime', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => GameScore.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error obteniendo puntajes del jugador: $e');
      return [];
    }
  }

  /// Obtiene el mejor puntaje global
  Future<GameScore?> getGlobalBestScore() async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.scoresCollection)
          .orderBy('survivedTime', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return GameScore.fromMap(querySnapshot.docs.first.data());
      }
      return null;
    } catch (e) {
      print('Error obteniendo mejor puntaje global: $e');
      return null;
    }
  }

  /// Elimina todos los puntajes (solo para desarrollo/testing)
  Future<bool> deleteAllScores() async {
    try {
      final querySnapshot =
          await _firestore.collection(AppConstants.scoresCollection).get();

      for (var doc in querySnapshot.docs) {
        await doc.reference.delete();
      }
      return true;
    } catch (e) {
      print('Error eliminando puntajes: $e');
      return false;
    }
  }
}
