import 'package:flutter/material.dart';

import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/route_arguments.dart';
import '../widgets/catalog_search_delegate.dart';

const _superCategories = [
  _CategoryItem(AppStrings.categoryMen, 3, true),
  _CategoryItem(AppStrings.categoryWomen, 4, true),
  _CategoryItem(AppStrings.categoryHair, 3, true),
  _CategoryItem(AppStrings.categoryNail, 4, true),
];

const _standaloneCategories = [
  _CategoryItem(AppStrings.categoryFacial, 3, false),
  _CategoryItem(AppStrings.categoryWax, 4, false),
  _CategoryItem(AppStrings.categoryMassage, 3, false),
];

class ServiceCategoriesScreen extends StatelessWidget {
  const ServiceCategoriesScreen({super.key});

  Future<void> _searchCategories(BuildContext context) async {
    final selected = await showSearch<_CategoryItem?>(
      context: context,
      delegate: CatalogSearchDelegate<_CategoryItem>(
        items: [..._superCategories, ..._standaloneCategories],
        titleFor: (item) => item.title,
        subtitleFor: (item) => item.subcategories
            ? AppStrings.subcategoryCount(item.count)
            : AppStrings.serviceCountDescription(item.count),
      ),
    );
    if (selected != null && context.mounted) {
      _openCategory(context, selected.title);
    }
  }

  void _openCategory(BuildContext context, String title) {
    final category = switch (title) {
      AppStrings.categoryMen ||
      AppStrings.categoryWomen ||
      AppStrings.categoryHair => AppStrings.categoryHairCut,
      AppStrings.categoryNail => AppStrings.categoryNails,
      AppStrings.categoryFacial => AppStrings.categoryFacial,
      AppStrings.categoryWax => AppStrings.categoryWax,
      _ => AppStrings.categoryMassage,
    };
    Navigator.pushNamed(
      context,
      '/services',
      arguments: ServiceRouteArgs(initialCategory: category),
    );
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: AppStrings.chooseServices,
    maxWidth: 900,
    actions: [SearchActionButton(onPressed: () => _searchCategories(context))],
    child: ListView(
      padding: EdgeInsets.all(R.pad(context)),
      children: [
        _CategorySection(
          title: AppStrings.superCategory,
          items: _superCategories,
          onSelect: (item) => _openCategory(context, item.title),
        ),
        const SizedBox(height: 20),
        _CategorySection(
          title: AppStrings.standaloneCategory,
          items: _standaloneCategories,
          onSelect: (item) => _openCategory(context, item.title),
        ),
      ],
    ),
  );
}

class _CategoryItem {
  final String title;
  final int count;
  final bool subcategories;

  const _CategoryItem(this.title, this.count, this.subcategories);
}

class _CategorySection extends StatelessWidget {
  final String title;
  final List<_CategoryItem> items;
  final ValueChanged<_CategoryItem> onSelect;

  const _CategorySection({
    required this.title,
    required this.items,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final columns = R.cols(context, 2, 4);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(title, style: AppTypography.sectionEyebrow),
        ),
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.75,
          children: [
            for (final item in items)
              _CategoryCard(item: item, onTap: () => onSelect(item)),
          ],
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final _CategoryItem item;
  final VoidCallback onTap;

  const _CategoryCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: AppTypography.cardTitle),
                  Text(
                    item.subcategories
                        ? AppStrings.subcategoryCount(item.count)
                        : AppStrings.serviceCountDescription(item.count),
                    style: AppTypography.captionSmall,
                  ),
                ],
              ),
            ),
            const Align(
              alignment: Alignment.bottomRight,
              child: Icon(Icons.chevron_right, size: 20),
            ),
          ],
        ),
      ),
    ),
  );
}
