import 'package:flutter/material.dart';
import '../../core/theme/app_sizes.dart';
import '../models/character_model.dart';
import '../services/character_lookup_service.dart';
import 'character_avatar.dart';

/// A horizontally-scrollable grid of character bubbles that lets the user
/// pick one avatar. Loads character list from [CharacterLookupService].
///
/// Conforms to the callback-driven design pattern: all selection events are
/// propagated upward via [onSelect]. The widget itself holds no cubit/bloc.
class CharacterSelector extends StatefulWidget {
  const CharacterSelector({
    super.key,
    required this.selectedCharacter,
    required this.onSelect,
    this.onLoaded,
  });

  final CharacterModel? selectedCharacter;
  final ValueChanged<CharacterModel?> onSelect;
  final ValueChanged<List<CharacterModel>>? onLoaded;

  @override
  State<CharacterSelector> createState() => _CharacterSelectorState();
}

class _CharacterSelectorState extends State<CharacterSelector> {
  List<CharacterModel> _characters = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCharacters();
  }

  Future<void> _loadCharacters() async {
    final list = await CharacterLookupService.instance.loadCharacters();
    if (mounted) {
      setState(() {
        _characters = list;
        _isLoading = false;
      });
      if (widget.onLoaded != null) {
        widget.onLoaded!(list);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: SizedBox(
          width: AppSizes.authSpinnerSize,
          height: AppSizes.authSpinnerSize,
          child: CircularProgressIndicator(
            strokeWidth: AppSizes.xxs,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
      );
    }

    if (_characters.isEmpty) {
      return const SizedBox.shrink();
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: _characters.map((character) {
          final isSelected = widget.selectedCharacter?.id == character.id;

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.xs + AppSizes.xxs,
            ),
            child: GestureDetector(
              onTap: () => widget.onSelect(isSelected ? null : character),
              child: CharacterAvatar(
                character: character,
                size: AppSizes.activeAvatarRingSize + AppSizes.sm,
                isSelected: isSelected,
                ringColor: Colors.white,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
