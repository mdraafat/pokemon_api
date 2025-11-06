import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pokemon.dart';
import '../models/pokemon_species.dart';
import '../services/pokemon_service.dart';
import '../providers/favorites_provider.dart';
import '../widgets/type_chip.dart';
import '../widgets/evolution_chip.dart';

class DetailScreen extends StatefulWidget {
  final int pokemonId;

  const DetailScreen({super.key, required this.pokemonId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final PokemonService _service = PokemonService();
  Pokemon? _pokemon;
  List<String> _weaknesses = [];
  List<EvolutionItem> _evolutions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPokemonDetails();
  }

  Future<void> _loadPokemonDetails() async {
    try {
      final pokemon = await _service.fetchPokemonById(widget.pokemonId);

      /// Load weaknesses from first type
      final weaknesses = pokemon.types.isNotEmpty
          ? await _service.fetchTypeWeaknesses(pokemon.types[0])
          : <String>[];

      /// Load evolution chain
      List<EvolutionItem> evolutions = [];

      final species = await _service.fetchPokemonSpecies(widget.pokemonId);
      final evolutionChain = await _service.fetchEvolutionChain(
        species.evolutionChainUrl,
      );
      evolutions = evolutionChain.evolutions;

      if (mounted) {
        setState(() {
          _pokemon = pokemon;
          _weaknesses = weaknesses;
          _evolutions = evolutions;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error loading details: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.cyan,
        title: Text(_pokemon?.capitalizedName ?? 'Loading...'),
        actions: [
          if (_pokemon != null)
            Consumer<FavoritesProvider>(
              builder: (context, favProvider, child) {
                final isFavorite = favProvider.isFavorite(_pokemon!.id);
                return IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                  onPressed: () {
                    favProvider.toggleFavorite(_pokemon!.id);
                  },
                );
              },
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : _pokemon == null
          ? const Center(child: Text('Failed to load Pokemon'))
          : _DetailBody(
              pokemon: _pokemon!,
              weaknesses: _weaknesses,
              evolutions: _evolutions,
            ),
    );
  }
}

/// Detail screen body widget
class _DetailBody extends StatelessWidget {
  final Pokemon pokemon;
  final List<String> weaknesses;
  final List<EvolutionItem> evolutions;

  const _DetailBody({
    required this.pokemon,
    required this.weaknesses,
    required this.evolutions,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          height: MediaQuery.of(context).size.height / 1.5,
          width: MediaQuery.of(context).size.width - 20,
          left: 10,
          top: MediaQuery.of(context).size.height * 0.1,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(height: 70),
                  Text(
                    pokemon.capitalizedName,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Height: ${pokemon.heightInMeters}'),
                  Text('Weight: ${pokemon.weightInKg}'),
                  const Text(
                    'Types',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Wrap(
                    spacing: 8,
                    children: pokemon.types
                        .map((type) => TypeChip(type: type))
                        .toList(),
                  ),
                  const Text(
                    'Weaknesses',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Wrap(
                    spacing: 8,
                    children: weaknesses
                        .map(
                          (weakness) =>
                              TypeChip(type: weakness, color: Colors.red),
                        )
                        .toList(),
                  ),
                  if (evolutions.isNotEmpty) ...[
                    const Text(
                      'Evolution Chain',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Wrap(
                      spacing: 8,
                      children: evolutions
                          .map((evo) => EvolutionChip(evolution: evo))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Hero(
            tag: 'pokemon-${pokemon.id}',
            child: pokemon.imageUrl.isNotEmpty
                ? Image.network(
                    pokemon.imageUrl,
                    height: 200,
                    width: 200,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.error, size: 100);
                    },
                  )
                : const Icon(Icons.catching_pokemon, size: 100),
          ),
        ),
      ],
    );
  }
}
