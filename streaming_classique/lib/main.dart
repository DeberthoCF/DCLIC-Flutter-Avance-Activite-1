import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import 'dart:math';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Streaming Haïti",
      home: const MapremierePage(),
    );
  }
}

class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barre supérieure
      appBar: AppBar(
        backgroundColor: Colors.amber,

        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {},
        ),

        title: const Text(
          "Vos émissions en streaming",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {},
          ),
        ],
      ),

      // Corps temporaire de la page
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: partieGrilleImage(),
        ),
      ),

      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Recherche",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}

// Widget réutilisable représentant une émission
class IdentificationStreaming extends StatelessWidget {

  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),

        child: GestureDetector(

          // Navigation vers les détails
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  nomStream: nomStream,
                  chaineRadio: chaineRadio,
                ),
              ),
            );
          },

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Animation de transition de l'image
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      nomStream,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      chaineRadio,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

// Grille responsive des émissions haïtiennes
class partieGrilleImage extends StatelessWidget {

  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {

    return ResponsiveGridList(
      desiredItemWidth: 170,
      minSpacing: 12,

      children: const [

        IdentificationStreaming(
          tagStream: "actualites",
          imageStream: "assets/images/actualites.jpg",
          nomStream: "Actualités nationales",
          chaineRadio: "Radio Caraïbes",
        ),

        IdentificationStreaming(
          tagStream: "football",
          imageStream: "assets/images/football.jpg",
          nomStream: "Match de football",
          chaineRadio: "Radio Kiskeya",
        ),

        IdentificationStreaming(
          tagStream: "documentaires",
          imageStream: "assets/images/documentaires.jpg",
          nomStream: "Documentaires",
          chaineRadio: "Radio Métropole",
        ),

        IdentificationStreaming(
          tagStream: "education",
          imageStream: "assets/images/education.jpg",
          nomStream: "Éducation et savoir",
          chaineRadio: "Radio Lumière",
        ),

        IdentificationStreaming(
          tagStream: "technologie",
          imageStream: "assets/images/technologie.jpg",
          nomStream: "Technologie et innovation",
          chaineRadio: "Radio Vision 2000",
        ),

        IdentificationStreaming(
          tagStream: "culture",
          imageStream: "assets/images/culture.jpg",
          nomStream: "Culture haïtienne",
          chaineRadio: "Scoop TV",
        ),

      ],
    );
  }
}

// Page présentant les détails d'une émission
class AlbumStreaming extends StatelessWidget {

  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  // Diffusions générées à la création de la page
  final List<Map<String, dynamic>> diffusions;

  AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  }) : diffusions = genererDiffusions();

  // Génération des dates et durées aléatoires
  static List<Map<String, dynamic>> genererDiffusions() {

    final random = Random();

    return List.generate(5, (index) {

      final date = DateTime.now().subtract(
        Duration(days: random.nextInt(365)),
      );

      final duree = random.nextInt(51) + 10;

      return {
        "nom": "Diffusion ${index + 1}",
        "date": date,
        "duree": duree,
      };
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text("Détails de l'émission"),
      ),

      body: ListView(
        children: [

          // Image principale avec transition Hero
          Hero(
            tag: tagStream,

            child: Image.asset(
              imageStream,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Informations de l'émission
          Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  nomStream,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  chaineRadio,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 17,
                  ),
                ),

              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16),

            child: Text(
              "Diffusions récentes",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Affichage des cinq diffusions
          ...diffusions.map((diffusion) {

            final DateTime date = diffusion["date"];

            final String dateFormatee =
                "${date.day.toString().padLeft(2, '0')}/"
                "${date.month.toString().padLeft(2, '0')}/"
                "${date.year}";

            return Card(
              margin: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),

              child: ListTile(

                leading: IconButton(
                  icon: const Icon(
                    Icons.volume_up,
                    color: Colors.deepPurple,
                  ),
                  onPressed: () {},
                ),

                title: Text(diffusion["nom"]),

                subtitle: Text(dateFormatee),

                trailing: Text(
                  "${diffusion['duree']} min",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ),
            );
          }),

        ],
      ),
    );
  }
}