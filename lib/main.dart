import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'controllers/redacteur_controller.dart';
import 'views/page_accueil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    runApp(MonApplication(controller: RedacteurController()));
  } catch (error) {
    debugPrint('Initialisation Firebase : $error');
    runApp(const ErreurInitialisation());
  }
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key, required this.controller});

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magazine Infos',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B1749)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF9B1749),
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: PageAccueil(controller: controller),
    );
  }
}

class ErreurInitialisation extends StatelessWidget {
  const ErreurInitialisation({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Connexion Firebase non initialisée. Vérifiez le fichier '
                'google-services.json et la configuration Gradle, puis relancez.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
