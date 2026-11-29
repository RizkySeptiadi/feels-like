import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';

/// M3 pill-shaped live search bar with an Expanded TextField and clear button.
class ImpactSearchBar extends StatefulWidget {
  const ImpactSearchBar({
    super.key,
    required this.query,
    required this.onQueryChanged,
    required this.onClear,
  });

  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClear;

  @override
  State<ImpactSearchBar> createState() => _ImpactSearchBarState();
}

class _ImpactSearchBarState extends State<ImpactSearchBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.query);
  }

  @override
  void didUpdateWidget(covariant ImpactSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.query,
        selection: TextSelection.collapsed(offset: widget.query.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final fillColor = colorScheme.brightness == Brightness.light
        ? colorScheme.surfaceContainerLow
        : colorScheme.surfaceContainer;

    return Container(
      height: AppSpacing.searchBarHeight,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: AppRadii.searchBarBorder,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.sm,
            ),
            child: Icon(
              Icons.search_rounded,
              size: 20,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: TextField(
              key: const Key('impact-search-field'),
              controller: _controller,
              onChanged: widget.onQueryChanged,
              textInputAction: TextInputAction.search,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: 'Search visor, run, UV, commute...',
                hintStyle: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          if (widget.query.isNotEmpty)
            IconButton(
              key: const Key('clear-search-button'),
              onPressed: widget.onClear,
              tooltip: 'Clear search',
              icon: Icon(
                Icons.close_rounded,
                size: 20,
                color: colorScheme.onSurfaceVariant,
              ),
            )
          else
            const SizedBox(width: AppSpacing.md),
        ],
      ),
    );
  }
}
