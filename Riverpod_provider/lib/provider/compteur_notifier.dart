import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. La classe qui gère la valeur et la logique
class CompteurNotifier extends Notifier<int> {
  @override
  int build() {
    return 0; // Valeur initiale du compteur
  }

  void incrementer() {
    state = state + 1; // 'state' représente la valeur actuelle (l'int)
  }

  void decrementer() {
    state = state - 1;
  }

  void reinitialiser() {
    state = 0;
  }
}

// 2. Le Provider global que l'UI va écouter
final compteurProvider = NotifierProvider<CompteurNotifier, int>(() {
  return CompteurNotifier();
});