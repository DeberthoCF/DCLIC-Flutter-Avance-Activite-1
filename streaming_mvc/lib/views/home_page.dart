import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import 'grille_emissions.dart';
import 'detail_page.dart';

// Page principale de l'application
class HomePage extends StatelessWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,

        leading: IconButton(icon: const Icon(Icons.search), onPressed: () {}),

        title: const Text(
          "Vos émissions en streaming",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        centerTitle: true,

        actions: [IconButton(icon: const Icon(Icons.list), onPressed: () {})],
      ),

      // Écoute des changements du contrôleur
      body: AnimatedBuilder(
        animation: controller,

        builder: (context, child) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(8),

              child: GrilleEmissions(
                emissions: controller.getEmissions(),

                onTap: (emission) {
                  final selection = controller.onEmissionSelected(emission);

                  final diffusions = controller.genererDiffusions();

                  // La navigation est gérée par la vue
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) => DetailPage(
                        emission: selection,
                        diffusions: diffusions,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),

          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Recherche"),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
