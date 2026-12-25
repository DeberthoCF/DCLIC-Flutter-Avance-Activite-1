import 'dart:math';
import 'package:flutter/foundation.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';

// Contrôleur responsable de la gestion des émissions
class EmissionController extends ChangeNotifier {
  // Liste privée des émissions
  final List<Emission> _emissions = [];

  // Chargement des données simulées
  void loadEmissions() {
    _emissions.clear();

    _emissions.addAll([
      const Emission(
        id: "actualites",
        nom: "Actualités nationales",
        chaine: "Radio Caraïbes",
        image: "assets/images/actualites.jpg",
      ),

      const Emission(
        id: "football",
        nom: "Match de football",
        chaine: "Radio Kiskeya",
        image: "assets/images/football.jpg",
      ),

      const Emission(
        id: "documentaires",
        nom: "Documentaires",
        chaine: "Radio Métropole",
        image: "assets/images/documentaires.jpg",
      ),

      const Emission(
        id: "education",
        nom: "Éducation et savoir",
        chaine: "Radio Lumière",
        image: "assets/images/education.jpg",
      ),

      const Emission(
        id: "technologie",
        nom: "Technologie et innovation",
        chaine: "Radio Vision 2000",
        image: "assets/images/technologie.jpg",
      ),

      const Emission(
        id: "culture",
        nom: "Culture haïtienne",
        chaine: "Scoop TV",
        image: "assets/images/culture.jpg",
      ),
    ]);

    // Informe les vues qui écoutent le contrôleur
    notifyListeners();
  }

  // Retourne la liste sans autoriser sa modification directe
  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  // Traite la sélection d'une émission
  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  // Génération de cinq diffusions aléatoires
  List<Diffusion> genererDiffusions() {
    final random = Random();

    return List.generate(5, (index) {
      final date = DateTime.now().subtract(Duration(days: random.nextInt(365)));

      final duree = random.nextInt(51) + 10;

      return Diffusion(nom: "Diffusion ${index + 1}", date: date, duree: duree);
    });
  }
}
