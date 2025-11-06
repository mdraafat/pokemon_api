/// Pokemon model from PokeAPI
class Pokemon {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final int height;
  final int weight;

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.height,
    required this.weight,
  });

  /// Create Pokemon from PokeAPI JSON response
  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final types = (json['types'] as List)
        .map((t) => t['type']['name'] as String)
        .toList();

    final sprites = json['sprites'] as Map<String, dynamic>?;
    final other = sprites?['other'] as Map<String, dynamic>?;
    final artwork = other?['official-artwork'] as Map<String, dynamic>?;
    final frontArtwork = artwork?['front_default'] as String?;
    final frontDefault = sprites?['front_default'] as String?;

    return Pokemon(
      id: json['id'],
      name: json['name'],
      imageUrl: frontArtwork ?? frontDefault ?? '',
      types: types,
      height: json['height'],
      weight: json['weight'],
    );
  }

  /// Formatted height in meters
  String get heightInMeters => '${(height / 10).toStringAsFixed(1)} m';

  /// Formatted weight in kilograms
  String get weightInKg => '${(weight / 10).toStringAsFixed(1)} kg';

  /// Capitalized name
  String get capitalizedName =>
      name[0].toUpperCase() + name.substring(1);
}

/// Pokemon list response from PokeAPI
class PokemonListItem {
  final String name;
  final String url;

  PokemonListItem({
    required this.name,
    required this.url,
  });

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    return PokemonListItem(
      name: json['name'],
      url: json['url'],
    );
  }

  /// Extract Pokemon ID from URL
  int get id {
    final parts = url.split('/');
    return int.parse(parts[parts.length - 2]);
  }
}
