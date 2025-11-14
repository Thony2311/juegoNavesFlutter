import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Servicio para manejar el almacenamiento local
class StorageService {
  static StorageService? _instance;
  SharedPreferences? _prefs;

  StorageService._();

  /// Obtiene la instancia única del servicio
  static Future<StorageService> getInstance() async {
    if (_instance == null) {
      _instance = StorageService._();
      await _instance!._init();
    }
    return _instance!;
  }

  /// Inicializa SharedPreferences
  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Guarda el mejor puntaje localmente
  Future<bool> saveBestScore(int score) async {
    try {
      final currentBest = await getBestScore();
      if (score > currentBest) {
        return await _prefs!.setInt(AppConstants.bestScoreKey, score);
      }
      return false;
    } catch (e) {
      print('Error guardando mejor puntaje: $e');
      return false;
    }
  }

  /// Obtiene el mejor puntaje guardado localmente
  Future<int> getBestScore() async {
    try {
      return _prefs!.getInt(AppConstants.bestScoreKey) ?? 0;
    } catch (e) {
      print('Error obteniendo mejor puntaje: $e');
      return 0;
    }
  }

  /// Guarda la fecha de la última partida
  Future<bool> saveLastPlayed() async {
    try {
      return await _prefs!.setString(
        AppConstants.lastPlayedKey,
        DateTime.now().toIso8601String(),
      );
    } catch (e) {
      print('Error guardando última partida: $e');
      return false;
    }
  }

  /// Obtiene la fecha de la última partida
  Future<DateTime?> getLastPlayed() async {
    try {
      final dateString = _prefs!.getString(AppConstants.lastPlayedKey);
      if (dateString != null) {
        return DateTime.parse(dateString);
      }
      return null;
    } catch (e) {
      print('Error obteniendo última partida: $e');
      return null;
    }
  }

  /// Limpia todos los datos guardados
  Future<bool> clearAllData() async {
    try {
      return await _prefs!.clear();
    } catch (e) {
      print('Error limpiando datos: $e');
      return false;
    }
  }
}
