import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';
import '../screens/detail_screen.dart';

/// Grid item widget for displaying Pokemon in grid view
class PokemonGridItem extends StatefulWidget {
  final PokemonListItem pokemonListItem;

  const PokemonGridItem({
    super.key,
    required this.pokemonListItem,
  });

  @override
  State<PokemonGridItem> createState() => _PokemonGridItemState();
}

class _PokemonGridItemState extends State<PokemonGridItem> {
  final PokemonService _service = PokemonService();
  Pokemon? _pokemon;
  bool _isLoading = true;
  
  /// Cache for loaded Pokemon data
  static final Map<int, Pokemon> _cache = {};

  @override
  void initState() {
    super.initState();
    _loadPokemon();
  }

  Future<void> _loadPokemon() async {
    /// Use cached data if available
    if (_cache.containsKey(widget.pokemonListItem.id)) {
      setState(() {
        _pokemon = _cache[widget.pokemonListItem.id];
        _isLoading = false;
      });
      return;
    }

    try {
      final pokemon = await _service.fetchPokemonById(
        widget.pokemonListItem.id,
      );
      if (mounted) {
        setState(() {
          _pokemon = pokemon;
          _isLoading = false;
        });
        _cache[pokemon.id] = pokemon;
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Card(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_pokemon == null) {
      return const Card(
        child: Center(child: Icon(Icons.error)),
      );
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(pokemonId: _pokemon!.id),
          ),
        );
      },
      child: Hero(
        tag: 'pokemon-${_pokemon!.id}',
        child: Card(
          elevation: 4,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: _pokemon!.imageUrl.isNotEmpty
                    ? Image.network(
                        _pokemon!.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.catching_pokemon, size: 50);
                        },
                      )
                    : const Icon(Icons.catching_pokemon, size: 50),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  _pokemon!.capitalizedName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}