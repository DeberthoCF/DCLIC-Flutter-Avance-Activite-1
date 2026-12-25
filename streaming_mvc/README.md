# Streaming Haïti • Activité 1

**Debertho Lentz BELLEGARDE** — D-CLIC, développement mobile Flutter, niveau approfondi

Les deux projets présentent le même catalogue de six émissions. Une pression sur une carte ouvre le détail avec une transition Hero. Chaque ouverture génère cinq diffusions simulées, datées sur les 365 derniers jours, de 10 à 60 minutes chacune. Les associations entre émissions et chaînes sont fictives et les illustrations ont été générées pour cet exercice.

## Comparer les versions

Dans `streaming_classique`, les widgets et les traitements se trouvent dans `lib/main.dart`. La page AlbumStreaming génère les diffusions. Dans `streaming_mvc`, cette opération revient au contrôleur. La page de détail reçoit les résultats et formate les dates pour la lecture.

![Échanges entre les couches MVC](schema_mvc.png)

| Couche | Fichiers dans lib/ | Responsabilité |
|---|---|---|
| Modèle | models/emission.dart et models/diffusion.dart | Décrire les données avec des classes Dart indépendantes de Flutter. |
| Contrôleur | controllers/emission_controller.dart | Charger le catalogue, exposer une liste en lecture seule, traiter la sélection et générer les diffusions. |
| Vue | views/home_page.dart, grille_emissions.dart, carte_emission.dart et detail_page.dart | Afficher les cartes, transmettre les clics, ouvrir la page de détail et présenter les diffusions. |

Au démarrage, `main.dart` crée le contrôleur et charge les émissions. HomePage lit la liste avec `getEmissions()`. AnimatedBuilder écoute le contrôleur pour les changements ultérieurs signalés par `notifyListeners()`. Au clic, la carte transmet la sélection à HomePage via la grille. HomePage sollicite le contrôleur puis appelle `Navigator.push()`.

## Exécuter chaque version

Installer Flutter avec Chrome ou un appareil Android configuré. Environnement de développement utilisé sous Windows avec Flutter 3.44.9 et Dart 3.12.2. Une connexion est nécessaire pour récupérer les dépendances, dont responsive_grid.

Après extraction, ouvrir un terminal dans le dossier de la version choisie, au niveau de pubspec.yaml. Répéter pour l’autre projet.

```shell
flutter pub get
flutter analyze lib
flutter run -d chrome
```

Pour Android, lancer `flutter devices`, puis `flutter run -d ID` en remplaçant ID par l’identifiant du téléphone ou de l’émulateur.

## Tests manuels à reproduire

| Action | Résultat attendu |
|---|---|
| Ouvrir l’accueil et redimensionner la fenêtre | Les six images s’affichent et la grille adapte son nombre de colonnes. |
| Vérifier les barres | Loupe, liste, accueil, recherche et profil apparaissent avec leurs icônes. |
| Ouvrir deux cartes successivement avec retour entre les deux | L’image s’anime et le titre, la chaîne et la photo correspondent à la carte choisie. |
| Faire défiler le détail | Cinq diffusions présentent chacune un nom, une date au format JJ/MM/AAAA, une durée et une icône de volume. |
| Revenir à l’accueil | La grille reste accessible. |

La recherche, le bouton de liste, les onglets inférieurs et la lecture audio sont des éléments de démonstration sans action associée.
