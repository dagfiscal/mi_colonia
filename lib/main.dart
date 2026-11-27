
import 'package:flutter/material.dart';
import 'pantallas/inicio.dart';

void main() {
  runApp(const MiColoniaApp());
}

class MiColoniaApp extends StatelessWidget {
  const MiColoniaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Colonia',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),

      home: const InicioScreen(),
    );
  }
}
