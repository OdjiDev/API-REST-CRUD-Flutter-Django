import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../provider/compteur_notifier.dart';

// 1. La page redevient un StatelessWidget classique
class CompteurPage extends StatelessWidget {
  const CompteurPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ce message ne s'affiche QU'UNE SEULE FOIS au chargement de l'écran !
    debugPrint('--> [BUILD PAGE] CompteurPage complète s\'exécute !');

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.countertops),
        title: const Text('Compteur Riverpod'),
        actions: [
          // On peut utiliser Consumer localement même dans l'AppBar si besoin !
          Consumer(
            builder: (context, ref, child) {
              return IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  ref.read(compteurProvider.notifier).reinitialiser();
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () { /* Paramètres */ },
          )
        ],
      ),

      // 2. Le Consumer englobe SEULEMENT la zone qui a besoin de la donnée
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valeur actuelle du compteur :',
              style: TextStyle(fontSize: 18),
            ),

            //  SEUL CE WIDGET ÉCOUTE LE PROVIDER ET SE RE-BUILDE :
            Consumer(
              builder: (context, ref, child) {
                debugPrint('--> [BUILD TEXTE] Seul le chiffre se redessine !');
                final nombre = ref.watch(compteurProvider);

                return Text(
                  '$nombre',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),

      // 3. Les boutons d'action sont enveloppés dans un Consumer pour accéder à `ref`
      floatingActionButton: Consumer(
        builder: (context, ref, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                heroTag: 'btn1',
                onPressed: () {
                  ref.read(compteurProvider.notifier).decrementer();
                },
                child: const Icon(Icons.remove),
              ),
              const SizedBox(width: 10),
              FloatingActionButton(
                heroTag: 'btn2',
                onPressed: () {
                  ref.read(compteurProvider.notifier).incrementer();
                },
                child: const Icon(Icons.add),
              ),
            ],
          );
        },
      ),
    );
  }
}