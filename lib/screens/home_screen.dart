import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';
import '../widgets/pokemon_grid_item.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PokemonService _service = PokemonService();
  final List<PokemonListItem> _pokemonList = [];
  bool _isLoading = false;
  int _offset = 0;
  static const int _limit = 50;

  @override
  void initState() {
    super.initState();
    _loadPokemon();
  }

  Future<void> _loadPokemon() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      final newPokemon = await _service.fetchPokemonList(
        limit: _limit,
        offset: _offset,
      );
      setState(() {
        _pokemonList.addAll(newPokemon);
        _offset += _limit;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading Pokemon: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _pokemonList.clear();
      _offset = 0;
    });
    await _loadPokemon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokemon App'),
        backgroundColor: Colors.cyan,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoritesScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: _pokemonList.isEmpty && _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _refresh,
              child: GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: _pokemonList.length + 1,
                itemBuilder: (context, index) {
                  if (index == _pokemonList.length) {
                    return _isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : Center(
                            child: IconButton(
                              icon: const Icon(Icons.arrow_circle_down),
                              iconSize: 48,
                              color: Colors.cyan,
                              onPressed: _loadPokemon,
                            ),
                          );
                  }
                  return PokemonGridItem(
                    pokemonListItem: _pokemonList[index],
                  );
                },
              ),
            ),
    );
  }
}