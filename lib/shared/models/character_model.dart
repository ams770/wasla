import 'package:flutter/material.dart';

class CharacterModel {
  const CharacterModel({
    required this.id,
    required this.name,
    required this.colorHex,
    required this.localPath,
  });

  final int id;
  final String name;
  final String colorHex;
  final String localPath;

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] as int,
      name: json['name'] as String,
      colorHex: json['color'] as String,
      localPath: json['localPath'] as String,
    );
  }

  /// Parses the hex color string into a Flutter Color object.
  Color get color {
    final hex = colorHex.replaceAll('#', '');
    if (hex.length == 6) {
      return Color(int.parse('FF$hex', radix: 16));
    }
    return Color(int.parse(hex, radix: 16));
  }

  /// Gets the correct asset path, mapping the legacy assets/images/characters
  /// to assets/translations/characters where the files actually reside.
  String get assetPath {
    if (localPath.startsWith('assets/images/characters/')) {
      return localPath.replaceFirst(
        'assets/images/characters/',
        'assets/translations/characters/',
      );
    }
    return localPath;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CharacterModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
