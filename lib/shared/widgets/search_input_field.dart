import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

/// A reusable search input field that debounces typing events.
///
/// Triggers the [onChanged] callback after the user stops typing for
/// [debounceDuration] milliseconds. If the text is cleared, it notifies
/// the callback immediately to ensure responsive UI updates.
class SearchInputField extends StatefulWidget {
  const SearchInputField({
    super.key,
    required this.onChanged,
    this.debounceDuration = const Duration(
      milliseconds: AppConstants.searchDebounceDurationMs,
    ),
    this.hintText,
    this.controller,
  });

  final ValueChanged<String> onChanged;
  final Duration debounceDuration;
  final String? hintText;
  final TextEditingController? controller;

  @override
  State<SearchInputField> createState() => _SearchInputFieldState();
}

class _SearchInputFieldState extends State<SearchInputField> {
  late final TextEditingController _controller;
  Timer? _debounceTimer;
  String _lastVal = '';

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _lastVal = _controller.text;
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_onTextChanged);
    }
    super.dispose();
  }

  void _onTextChanged() {
    final currentText = _controller.text;
    if (currentText == _lastVal) return;
    _lastVal = currentText;

    _debounceTimer?.cancel();
    if (currentText.isEmpty) {
      widget.onChanged(currentText);
    } else {
      _debounceTimer = Timer(widget.debounceDuration, () {
        if (mounted) {
          widget.onChanged(_controller.text);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        return TextField(
          controller: _controller,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.textPrimary,
              ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    icon: const Icon(Icons.clear_rounded),
                    onPressed: () {
                      _controller.clear();
                    },
                  ),
          ),
        );
      },
    );
  }
}
