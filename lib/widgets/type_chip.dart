import 'package:flutter/material.dart';

/// Chip widget for displaying Pokemon types
class TypeChip extends StatelessWidget {
  final String type;
  final Color? color;

  const TypeChip({
    super.key,
    required this.type,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        type[0].toUpperCase() + type.substring(1),
        style: TextStyle(
          color: color != null ? Colors.white : Colors.black87,
        ),
      ),
      backgroundColor: color ?? _getTypeColor(type),
    );
  }

  /// Get color based on Pokemon type
  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'fire':
        return Colors.orange;
      case 'water':
        return Colors.blue;
      case 'grass':
        return Colors.green;
      case 'electric':
        return Colors.yellow;
      case 'psychic':
        return Colors.pink;
      case 'ice':
        return Colors.lightBlue;
      case 'dragon':
        return Colors.indigo;
      case 'dark':
        return Colors.brown;
      case 'fairy':
        return Colors.pinkAccent;
      case 'normal':
        return Colors.grey;
      case 'fighting':
        return Colors.redAccent;
      case 'flying':
        return Colors.lightBlueAccent;
      case 'poison':
        return Colors.purple;
      case 'ground':
        return Colors.brown.shade300;
      case 'rock':
        return Colors.brown.shade700;
      case 'bug':
        return Colors.lightGreen;
      case 'ghost':
        return Colors.deepPurple;
      case 'steel':
        return Colors.blueGrey;
      default:
        return Colors.amber;
    }
  }
}
