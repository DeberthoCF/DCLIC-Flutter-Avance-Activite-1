import 'package:flutter/material.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';

// Page présentant les détails d'une émission
class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text("Détails de l'émission"),
      ),

      body: ListView(
        children: [
          Hero(
            tag: emission.id,

            child: Image.asset(
              emission.image,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  emission.nom,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  emission.chaine,
                  style: const TextStyle(color: Colors.white70, fontSize: 17),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16),

            child: Text(
              "Diffusions récentes",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
          ),

          // Présentation des données reçues
          ...diffusions.map((diffusion) {
            final date = diffusion.date;

            final dateFormatee =
                "${date.day.toString().padLeft(2, '0')}/"
                "${date.month.toString().padLeft(2, '0')}/"
                "${date.year}";

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),

              child: ListTile(
                leading: IconButton(
                  icon: const Icon(Icons.volume_up, color: Colors.deepPurple),
                  onPressed: () {},
                ),

                title: Text(diffusion.nom),

                subtitle: Text(dateFormatee),

                trailing: Text(
                  "${diffusion.duree} min",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
