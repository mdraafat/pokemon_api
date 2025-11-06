import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';
import '../models/pokemon_species.dart';

/// Service to interact with PokeAPI
class PokemonService {
  static const String baseUrl = 'https://pokeapi.co/api/v2';

  /// Fetch list of Pokemon (paginated)
  Future<List<PokemonListItem>> fetchPokemonList({
    int limit = 50,
    int offset = 0,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/pokemon?limit=$limit&offset=$offset'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['results'] as List;
      return results.map((json) => PokemonListItem.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load Pokemon list');
    }
  }

  /// Fetch detailed Pokemon data by ID
  Future<Pokemon> fetchPokemonById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/pokemon/$id'),
    );

    if (response.statusCode == 200) {
      return Pokemon.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load Pokemon details');
    }
  }

  /// Fetch Pokemon species data for evolution info
  Future<PokemonSpecies> fetchPokemonSpecies(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/pokemon-species/$id'),
    );

    if (response.statusCode == 200) {
      return PokemonSpecies.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load Pokemon species');
    }
  }

  /// Fetch evolution chain
  Future<EvolutionChain> fetchEvolutionChain(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return EvolutionChain.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load evolution chain');
    }
  }

  /// Fetch type effectiveness (weaknesses)
  Future<List<String>> fetchTypeWeaknesses(String type) async {
    final response = await http.get(
      Uri.parse('$baseUrl/type/$type'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final damageRelations = data['damage_relations'];
      final weaknesses = (damageRelations['double_damage_from'] as List)
          .map((t) => t['name'] as String)
          .toList();
      return weaknesses;
    } else {
      return [];
    }
  }
}
