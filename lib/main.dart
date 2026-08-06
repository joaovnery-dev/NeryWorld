import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:nery_world/Telas/Home.dart';
import 'package:nery_world/Telas/Login.dart';
// Importe as opções geradas pelo CLI
import 'firebase_options.dart';

// Importe suas telas (substitua pelos seus arquivos reais)
// import 'screens/login_screen.dart';
// import 'screens/home_screen.dart';

void main() async {
  // 1. Garante que o binding do Flutter está pronto antes de chamar métodos async
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializa o Firebase com as configurações da plataforma atual
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
