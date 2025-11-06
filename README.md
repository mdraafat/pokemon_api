# Pokémon Flutter App

A Flutter app that fetches and displays Pokémon data using the [PokéAPI](https://pokeapi.co/api/v2).

## Screenshots
<p>
  <img src="screenshots/ss1.png" alt="Home Screen" width="30%" />
  <img src="screenshots/ss2.png" alt="Detail Screen" width="30%" />
  <img src="screenshots/ss3.png" alt="Favorites Screen" width="30%" />
</p>


## File Structure
```
lib/
├── models/
│   ├── pokemon_species.dart
│   └── pokemon.dart
├── providers/
│   └── favorites_provider.dart
├── screens/
│   ├── detail_screen.dart
│   ├── favorites_screen.dart
│   └── home_screen.dart
├── services/
│   └── pokemon_service.dart
├── widgets/
│   ├── evolution_chip.dart
│   ├── pokemon_grid_item.dart
│   └── type_chip.dart
└── main.dart
```

## API Usage
This app uses the [PokéAPI](https://pokeapi.co/api/v2) to fetch Pokémon data. The API is free and does not require an API key.

## Dependencies
- `http`: For making HTTP requests to the PokéAPI.
- `provider`: For state management.