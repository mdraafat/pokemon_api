import 'package:flutter/material.dart';
import '../models/pokemon_species.dart';
import '../screens/detail_screen.dart';

class EvolutionChip extends StatelessWidget {
  final EvolutionItem evolution;

  const EvolutionChip({
    super.key,
    required this.evolution,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(
        evolution.capitalizedName,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.green,
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(pokemonId: evolution.id),
          ),
        );
      },
    );
  }
}
