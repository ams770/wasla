import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/character_model.dart';

class CharacterLookupService {
  CharacterLookupService._privateConstructor();

  static final CharacterLookupService instance =
      CharacterLookupService._privateConstructor();

  List<CharacterModel>? _cachedCharacters;

  List<CharacterModel>? get cachedCharacters => _cachedCharacters;

  /// Loads characters list from the lookup JSON asset.
  Future<List<CharacterModel>> loadCharacters() async {
    if (_cachedCharacters != null) {
      return _cachedCharacters!;
    }

    try {
      final jsonString = await rootBundle.loadString(
        'assets/lookup/lookup.json',
      );
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final charactersJson = jsonMap['characters'] as List<dynamic>;

      _cachedCharacters = charactersJson
          .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedCharacters!;
    } catch (e) {
      return [];
    }
  }

  /// Synchronously finds a character by its asset path or original lookup path.
  CharacterModel? findCharacter(String photoUrl) {
    final list = _cachedCharacters;
    if (list == null) return null;
    for (final char in list) {
      if (char.assetPath == photoUrl || char.localPath == photoUrl) {
        return char;
      }
    }
    return null;
  }

  /// Synchronously finds a character by its integer ID.
  CharacterModel? findCharacterById(int id) {
    final list = _cachedCharacters;
    if (list == null) return null;
    for (final char in list) {
      if (char.id == id) return char;
    }
    return null;
  }
}
