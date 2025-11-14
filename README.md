# 🚀 Batalla Espacial - Juego de Naves

Juego clásico de naves espaciales desarrollado en Flutter para el parcial de Desarrollo Móvil.

## 📋 Características

- ✅ **Firebase**: Almacenamiento de puntajes en la nube
- ✅ **Local Storage**: Guardado de mejor puntaje localmente usando SharedPreferences
- ✅ **Pruebas Unitarias**: Cobertura completa de modelos y lógica del juego
- ✅ **Versionamiento Git**: Control de versiones con .gitignore configurado
- ✅ **Arquitectura Organizada**: Separación clara de componentes

## 🎮 Mecánicas del Juego

- **3 Vidas**: El jugador comienza con 3 vidas
- **Aumento de Velocidad**: Cada 2 minutos la velocidad de los enemigos aumenta
- **Sistema de Puntaje**: El puntaje es el tiempo que sobrevive el jugador
- **Controles**:
  - Arrastra el dedo para mover la nave
  - Toca la pantalla para disparar

## 📁 Estructura del Proyecto

```
lib/
├── constants/          # Constantes, colores y configuración
│   └── app_constants.dart
├── models/            # Modelos de datos
│   ├── player.dart
│   ├── enemy.dart
│   ├── bullet.dart
│   └── game_score.dart
├── services/          # Servicios (Firebase, Storage)
│   ├── firebase_service.dart
│   └── storage_service.dart
├── controllers/       # Lógica del juego
│   └── game_controller.dart
├── screens/           # Pantallas de la aplicación
│   ├── home_screen.dart
│   ├── game_screen.dart
│   └── game_over_screen.dart
├── widgets/           # Widgets reutilizables
│   ├── player_widget.dart
│   ├── enemy_widget.dart
│   ├── bullet_widget.dart
│   └── game_hud.dart
└── main.dart          # Punto de entrada

test/
└── models/            # Pruebas unitarias
    ├── player_test.dart
    ├── enemy_test.dart
    ├── bullet_test.dart
    └── game_score_test.dart
```

## 🛠️ Configuración

### Prerequisitos

- Flutter SDK (3.9.2 o superior)
- Dart SDK (incluido con Flutter)
- Cuenta de Firebase (para el almacenamiento en la nube)

### Instalación

1. **Clonar el repositorio**:
```bash
git clone <url-del-repositorio>
cd flutter_parcial_2025
```

2. **Instalar dependencias**:
```bash
flutter pub get
```

3. **Configurar Firebase**:
   - Ve a [Firebase Console](https://console.firebase.google.com/)
   - Crea un nuevo proyecto
   - Agrega una aplicación (Android/iOS/Web según tu plataforma)
   - Descarga los archivos de configuración:
     - Android: `google-services.json` → `android/app/`
     - iOS: `GoogleService-Info.plist` → `ios/Runner/`
   - Actualiza `lib/firebase_options.dart` con tus credenciales

4. **Ejecutar la aplicación**:
```bash
flutter run
```

## 🧪 Pruebas

Ejecutar todas las pruebas unitarias:

```bash
flutter test
```

Ejecutar pruebas con cobertura:

```bash
flutter test --coverage
```

Ver reporte de cobertura:

```bash
genhtml coverage/lcov.info -o coverage/html
```

## 🎨 Paleta de Colores

El juego utiliza una paleta de colores definida en `constants/app_constants.dart`:

- **Fondo**: `#0A0E27` (Azul oscuro espacial)
- **Primario**: `#00D9FF` (Cian brillante)
- **Secundario**: `#FF006E` (Rosa intenso)
- **Acento**: `#FFBE0B` (Amarillo dorado)
- **Jugador**: `#00F5FF` (Cian claro)
- **Enemigos**: `#FF006E` (Rosa/Rojo)
- **Balas**: `#FFBE0B` (Amarillo)

## 📦 Dependencias

### Principales
- `firebase_core`: ^3.6.0
- `cloud_firestore`: ^5.4.4
- `shared_preferences`: ^2.3.2
- `provider`: ^6.1.2

### Desarrollo
- `flutter_test`: SDK
- `flutter_lints`: ^5.0.0
- `mockito`: ^5.4.4
- `build_runner`: ^2.4.13

## 🚀 Características Técnicas

### State Management
- Uso de **Provider** para gestión de estado
- Patrón **ChangeNotifier** en el GameController

### Persistencia de Datos
- **SharedPreferences**: Almacenamiento local del mejor puntaje
- **Cloud Firestore**: Almacenamiento de puntajes en la nube

### Arquitectura
- **Separación de responsabilidades**: Modelos, Servicios, Controladores, Vistas
- **Widgets personalizados**: Componentes reutilizables para jugador, enemigos y balas
- **Custom Painters**: Dibujo personalizado de elementos del juego

## 📝 Notas de Desarrollo

- El juego está optimizado para dispositivos móviles en orientación vertical
- Se utiliza un game loop de ~60 FPS para movimiento fluido
- Detección de colisiones mediante AABB (Axis-Aligned Bounding Box)
- Sistema de cooldown para disparos del jugador

## 👨‍💻 Autor

Proyecto desarrollado para el Parcial de Desarrollo Móvil 2025

## 📄 Licencia

Este proyecto es para fines educativos.

