import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../models/pokemon.dart';
import '../widgets/pokemon_grid_item.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.cyan,
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favoritesProvider, child) {
          final favoriteIds = favoritesProvider.favoriteIds.toList();

          if (favoriteIds.isEmpty) {
            return const Center(
              child: Text(
                'No favorites yet!\nTap the heart icon on Pokemon to add them.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: favoriteIds.length,
            itemBuilder: (context, index) {
              final id = favoriteIds[index];
              return PokemonGridItem(
                pokemonListItem: PokemonListItem(
                  name: 'pokemon-$id',
                  url: 'https://pokeapi.co/api/v2/pokemon/$id/',
                ),
              );
            },
          );
        },
      ),
    );
  }
}