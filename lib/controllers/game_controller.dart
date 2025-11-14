import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/player.dart';
import '../models/enemy.dart';
import '../models/bullet.dart';
import '../models/game_score.dart';
import '../services/storage_service.dart';
import '../services/firebase_service.dart';

/// Enumeración de estados del juego
enum GameState {
  idle,
  playing,
  paused,
  gameOver,
}

/// Controlador principal del juego
class GameController extends ChangeNotifier {
  // Servicios
  final StorageService _storageService;
  final FirebaseService _firebaseService;

  // Estado del juego
  GameState _gameState = GameState.idle;
  Player? _player;
  final List<Enemy> _enemies = [];
  final List<Bullet> _bullets = [];

  // Temporizadores
  Timer? _gameLoopTimer;
  Timer? _enemySpawnTimer;
  int _elapsedSeconds = 0;
  Timer? _timeTimer;

  // Velocidad del juego
  double _currentEnemySpeed = AppConstants.initialEnemySpeed;
  int _lastSpeedIncrement = 0;

  // Control de disparos
  int _lastBulletTime = 0;

  // Dimensiones de la pantalla
  double _screenWidth = 0;
  double _screenHeight = 0;

  // Random para generar enemigos
  final Random _random = Random();

  GameController({
    required StorageService storageService,
    required FirebaseService firebaseService,
  })  : _storageService = storageService,
        _firebaseService = firebaseService;

  // Getters
  GameState get gameState => _gameState;
  Player? get player => _player;
  List<Enemy> get enemies => _enemies;
  List<Bullet> get bullets => _bullets;
  int get elapsedSeconds => _elapsedSeconds;
  double get currentEnemySpeed => _currentEnemySpeed;

  /// Inicializa el juego con las dimensiones de la pantalla
  void initGame(double width, double height) {
    _screenWidth = width;
    _screenHeight = height;

    // Inicializa el jugador en el centro inferior
    _player = Player(
      x: width / 2 - AppConstants.playerWidth / 2,
      y: height - AppConstants.playerHeight - 50,
      width: AppConstants.playerWidth,
      height: AppConstants.playerHeight,
      lives: AppConstants.initialLives,
    );

    notifyListeners();
  }

  /// Inicia el juego
  void startGame() {
    if (_gameState == GameState.playing) return;

    _gameState = GameState.playing;
    _elapsedSeconds = 0;
    _currentEnemySpeed = AppConstants.initialEnemySpeed;
    _lastSpeedIncrement = 0;
    _enemies.clear();
    _bullets.clear();

    // Reinicia las vidas del jugador
    if (_player != null) {
      _player!.lives = AppConstants.initialLives;
    }

    // Inicia los temporizadores
    _startGameLoop();
    _startEnemySpawner();
    _startTimeCounter();

    notifyListeners();
  }

  /// Inicia el loop principal del juego
  void _startGameLoop() {
    _gameLoopTimer = Timer.periodic(
      const Duration(milliseconds: 16), // ~60 FPS
      (timer) {
        _updateGame();
      },
    );
  }

  /// Inicia el generador de enemigos
  void _startEnemySpawner() {
    _enemySpawnTimer = Timer.periodic(
      Duration(milliseconds: AppConstants.enemySpawnInterval),
      (timer) {
        _spawnEnemy();
      },
    );
  }

  /// Inicia el contador de tiempo
  void _startTimeCounter() {
    _timeTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        _elapsedSeconds++;
        _checkSpeedIncrease();
        notifyListeners();
      },
    );
  }

  /// Verifica si debe aumentar la velocidad
  void _checkSpeedIncrease() {
    int currentInterval = _elapsedSeconds ~/ AppConstants.speedIncrementInterval;
    if (currentInterval > _lastSpeedIncrement) {
      _lastSpeedIncrement = currentInterval;
      _currentEnemySpeed += AppConstants.speedIncrement;
      //print('Velocidad aumentada a: $_currentEnemySpeed');
    }
  }

  /// Actualiza el estado del juego
  void _updateGame() {
    if (_gameState != GameState.playing) return;

    // Actualiza enemigos
    _updateEnemies();

    // Actualiza balas
    _updateBullets();

    // Verifica colisiones
    _checkCollisions();

    // Verifica si el juego terminó
    if (_player != null && !_player!.isAlive()) {
      _endGame();
    }

    notifyListeners();
  }

  /// Actualiza la posición de los enemigos
  void _updateEnemies() {
    _enemies.removeWhere((enemy) => !enemy.isActive);

    for (var enemy in _enemies) {
      enemy.moveDown(_currentEnemySpeed);

      // Si el enemigo pasa al jugador, el jugador pierde una vida
      if (enemy.y > _screenHeight - AppConstants.playerHeight - 50 &&
          enemy.isActive) {
        _player?.loseLife();
        enemy.deactivate();
      }

      // Elimina enemigos fuera de pantalla
      if (enemy.isOffScreen(_screenHeight)) {
        enemy.deactivate();
      }
    }
  }

  /// Actualiza la posición de las balas
  void _updateBullets() {
    _bullets.removeWhere((bullet) => !bullet.isActive);

    for (var bullet in _bullets) {
      bullet.moveUp(AppConstants.bulletSpeed);

      // Elimina balas fuera de pantalla
      if (bullet.isOffScreen()) {
        bullet.deactivate();
      }
    }
  }

  /// Verifica colisiones entre balas y enemigos
  void _checkCollisions() {
    for (var bullet in _bullets) {
      if (!bullet.isActive) continue;

      for (var enemy in _enemies) {
        if (!enemy.isActive) continue;

        // Detección de colisión simple (AABB)
        if (_isColliding(
          bullet.x,
          bullet.y,
          bullet.width,
          bullet.height,
          enemy.x,
          enemy.y,
          enemy.width,
          enemy.height,
        )) {
          bullet.deactivate();
          enemy.deactivate();
          break;
        }
      }
    }
  }

  /// Verifica si dos rectángulos colisionan
  bool _isColliding(
    double x1,
    double y1,
    double w1,
    double h1,
    double x2,
    double y2,
    double w2,
    double h2,
  ) {
    return x1 < x2 + w2 && x1 + w1 > x2 && y1 < y2 + h2 && y1 + h1 > y2;
  }

  /// Genera un nuevo enemigo
  void _spawnEnemy() {
    if (_gameState != GameState.playing) return;

    final x = _random.nextDouble() * (_screenWidth - AppConstants.enemyWidth);
    final enemy = Enemy(
      x: x,
      y: -AppConstants.enemyHeight,
      width: AppConstants.enemyWidth,
      height: AppConstants.enemyHeight,
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );

    _enemies.add(enemy);
  }

  /// Mueve el jugador a una posición
  void movePlayer(double x, double y) {
    if (_player == null || _gameState != GameState.playing) return;

    // Limita la posición del jugador dentro de la pantalla
    final newX = x.clamp(0.0, _screenWidth - AppConstants.playerWidth).toDouble();
    final newY = y.clamp(0.0, _screenHeight - AppConstants.playerHeight).toDouble();

    _player!.moveTo(newX, newY);
    notifyListeners();
  }

  /// Dispara una bala
  void shoot() {
    if (_player == null || _gameState != GameState.playing) return;

    final currentTime = DateTime.now().millisecondsSinceEpoch;
    if (currentTime - _lastBulletTime < AppConstants.bulletCooldown) {
      return; // Cooldown no ha pasado
    }

    _lastBulletTime = currentTime;

    final bullet = Bullet(
      x: _player!.centerX - AppConstants.bulletWidth / 2,
      y: _player!.y,
      width: AppConstants.bulletWidth,
      height: AppConstants.bulletHeight,
      id: currentTime.toString(),
    );

    _bullets.add(bullet);
  }

  /// Termina el juego
  Future<void> _endGame() async {
    _gameState = GameState.gameOver;
    _stopTimers();

    // Guarda el puntaje
    await _saveScore();

    notifyListeners();
  }

  /// Guarda el puntaje en local storage y Firebase
  Future<void> _saveScore() async {
    try {
      // Guarda localmente
      await _storageService.saveBestScore(_elapsedSeconds);
      await _storageService.saveLastPlayed();

      // Guarda en Firebase
      final score = GameScore(
        playerId: 'player_${DateTime.now().millisecondsSinceEpoch}',
        survivedTime: _elapsedSeconds,
        timestamp: DateTime.now(),
        playerName: 'Jugador',
      );

      await _firebaseService.saveScore(score);
    } catch (e) {
      //print('Error guardando puntaje: $e');
    }
  }

  /// Obtiene el mejor puntaje local
  Future<int> getBestScore() async {
    return await _storageService.getBestScore();
  }

  /// Pausa el juego
  void pauseGame() {
    if (_gameState == GameState.playing) {
      _gameState = GameState.paused;
      _stopTimers();
      notifyListeners();
    }
  }

  /// Reanuda el juego
  void resumeGame() {
    if (_gameState == GameState.paused) {
      _gameState = GameState.playing;
      _startGameLoop();
      _startEnemySpawner();
      _startTimeCounter();
      notifyListeners();
    }
  }

  /// Detiene todos los temporizadores
  void _stopTimers() {
    _gameLoopTimer?.cancel();
    _enemySpawnTimer?.cancel();
    _timeTimer?.cancel();
  }

  /// Reinicia el juego
  void resetGame() {
    _stopTimers();
    _gameState = GameState.idle;
    _enemies.clear();
    _bullets.clear();
    _elapsedSeconds = 0;
    _currentEnemySpeed = AppConstants.initialEnemySpeed;
    _lastSpeedIncrement = 0;

    if (_player != null) {
      _player!.lives = AppConstants.initialLives;
      _player!.x = _screenWidth / 2 - AppConstants.playerWidth / 2;
      _player!.y = _screenHeight - AppConstants.playerHeight - 50;
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimers();
    super.dispose();
  }
}
