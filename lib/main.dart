import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'controllers/game_controller.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';
import 'services/firebase_service.dart';
import 'constants/app_constants.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializa Firebase con las opciones de configuración
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Inicializa el servicio de almacenamiento local
  final storageService = await StorageService.getInstance();
  
  // Configura la orientación de la pantalla (solo para móvil, comentado para web)
  // await SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  
  runApp(MainApp(storageService: storageService));
}

class MainApp extends StatelessWidget {
  final StorageService storageService;
  
  const MainApp({super.key, required this.storageService});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GameController(
        storageService: storageService,
        firebaseService: FirebaseService(),
      ),
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: AppConstants.primaryColor,
          scaffoldBackgroundColor: AppConstants.backgroundColor,
          colorScheme: ColorScheme.dark(
            primary: AppConstants.primaryColor,
            secondary: AppConstants.secondaryColor,
            surface: AppConstants.backgroundColor,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
