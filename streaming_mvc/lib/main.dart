import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

// Point d'entrée de l'application
void main() {
  // Création du contrôleur
  final controller = EmissionController();

  // Chargement des émissions
  controller.loadEmissions();

  // Lancement de l'application
  runApp(MonApplication(controller: controller));
}

class MonApplication extends StatelessWidget {
  final EmissionController controller;

  const MonApplication({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Streaming Haïti MVC",

      home: HomePage(controller: controller),
    );
  }
}
