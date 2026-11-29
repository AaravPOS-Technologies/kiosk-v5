import 'package:flutter/material.dart';

import '../core/app_strings.dart';
import '../core/app_typography.dart';

/// Search overlay shared by the category and service pickers.
class CatalogSearchDelegate<T extends Object> extends SearchDelegate<T?> {
  final List<T> items;
  final String Function(T item) titleFor;
  final String Function(T item)? subtitleFor;

  CatalogSearchDelegate({
    required this.items,
    required this.titleFor,
    this.subtitleFor,
  });

  @override
  String get searchFieldLabel => AppStrings.search;

  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(
        tooltip: AppStrings.clearSearch,
        onPressed: () => query = '',
        icon: const Icon(Icons.clear),
      ),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    tooltip: AppStrings.back,
    onPressed: () => close(context, null),
    icon: const Icon(Icons.arrow_back),
  );

  @override
  Widget buildResults(BuildContext context) => _buildMatches(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildMatches(context);

  Widget _buildMatches(BuildContext context) {
    final normalizedQuery = query.trim().toLowerCase();
    final matches = items
        .where((item) => titleFor(item).toLowerCase().contains(normalizedQuery))
        .toList(growable: false);

    if (matches.isEmpty) {
      return Center(
        child: Text(AppStrings.noSearchResults, style: AppTypography.bodyMuted),
      );
    }

    return ListView.separated(
      itemCount: matches.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = matches[index];
        return ListTile(
          title: Text(titleFor(item), style: AppTypography.bodyMedium),
          subtitle: subtitleFor == null
              ? null
              : Text(subtitleFor!(item), style: AppTypography.captionSmall),
          onTap: () => close(context, item),
        );
      },
    );
  }
}
