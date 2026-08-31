import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../provider/compteur_notifier.dart';

// On utilise ConsumerWidget au lieu de StatelessWidget
class CompteurPage extends ConsumerWidget {
  const CompteurPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A. Écouter la valeur du compteur
    final nombre = ref.watch(compteurProvider);
    debugPrint('--> [BUILD] CompteurPage s\'exécute !');

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.countertops)  ,
        title: const Text('Compteur Riverpod'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Action : réinitialiser
              ref.read(compteurProvider.notifier).reinitialiser();
            },
          ),
          IconButton(
      icon: const Icon(Icons.settings),
      onPressed: () { /* Ouvrir paramètres */ },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valeur actuelle du compteur :',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '$nombre',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'btn1',
            onPressed: () {
              // Action : décrémenter
              ref.read(compteurProvider.notifier).decrementer();
            },
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            heroTag: 'btn2',
            onPressed: () {
              // Action : incrémenter
              ref.read(compteurProvider.notifier).incrementer();
            },
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}