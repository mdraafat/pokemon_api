/// Pokemon species data for evolution chain
class PokemonSpecies {
  final int id;
  final String name;
  final String evolutionChainUrl;

  PokemonSpecies({
    required this.id,
    required this.name,
    required this.evolutionChainUrl,
  });

  factory PokemonSpecies.fromJson(Map<String, dynamic> json) {
    return PokemonSpecies(
      id: json['id'],
      name: json['name'],
      evolutionChainUrl: json['evolution_chain']['url'],
    );
  }
}

/// Evolution chain item
class EvolutionChain {
  final List<EvolutionItem> evolutions;

  EvolutionChain({required this.evolutions});

  factory EvolutionChain.fromJson(Map<String, dynamic> json) {
    final chain = json['chain'];
    final evolutions = <EvolutionItem>[];
    
    _parseEvolutionChain(chain, evolutions);
    
    return EvolutionChain(evolutions: evolutions);
  }

  /// Recursively parse evolution chain
  static void _parseEvolutionChain(
    Map<String, dynamic> chain,
    List<EvolutionItem> evolutions,
  ) {
    final name = chain['species']['name'] as String;
    final url = chain['species']['url'] as String;
    final id = _extractIdFromUrl(url);
    
    evolutions.add(EvolutionItem(id: id, name: name));

    final evolvesTo = chain['evolves_to'] as List;
    for (var evolution in evolvesTo) {
      _parseEvolutionChain(evolution, evolutions);
    }
  }

  static int _extractIdFromUrl(String url) {
    final parts = url.split('/');
    return int.parse(parts[parts.length - 2]);
  }
}

class EvolutionItem {
  final int id;
  final String name;

  EvolutionItem({
    required this.id,
    required this.name,
  });

  String get capitalizedName => name[0].toUpperCase() + name.substring(1);
}
