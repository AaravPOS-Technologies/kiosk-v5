import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/booking/presentation/bloc/booking_bloc.dart';
import '../features/booking/presentation/bloc/booking_event.dart';
import '../features/booking/domain/entities/booking_entities.dart';
import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../widgets/catalog_search_delegate.dart';

class ServicesScreen extends StatelessWidget {
  final int? guestIndex;
  final String? initialCategory;
  const ServicesScreen({super.key, this.guestIndex, this.initialCategory});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<BookingBloc>().state;
    final activeGuestIndex = guestIndex ?? 0;
    final selectedServices = state.guests[activeGuestIndex].lines
        .map((line) => line.service)
        .toSet();
    final selectedNames = selectedServices
        .map((service) => service.name)
        .toSet();
    final categories = state.catalog.servicesByCategory.entries.toList()
      ..sort((a, b) {
        const order = [
          AppStrings.categoryHairCut,
          AppStrings.categoryMassage,
          AppStrings.categoryEyebrows,
          AppStrings.categoryNails,
        ];
        final ai = order.indexOf(a.key);
        final bi = order.indexOf(b.key);
        return (ai < 0 ? order.length : ai).compareTo(
          bi < 0 ? order.length : bi,
        );
      });

    final searchItems = [
      for (final entry in categories)
        for (final service in entry.value)
          _ServiceSearchResult(entry.key, service),
    ];

    void selectService(String category, Service service) {
      if (category == AppStrings.categoryHairCut) {
        context.read<BookingBloc>().add(
          ServiceSelectedInCategory(
            service: service,
            category: category,
            guestIndex: activeGuestIndex,
          ),
        );
      } else {
        context.read<BookingBloc>().add(
          ServiceAdded(service: service, guestIndex: activeGuestIndex),
        );
      }
      guestIndex == null
          ? Navigator.pushNamed(context, '/guests')
          : Navigator.pop(context);
    }

    Future<void> searchServices() async {
      final selected = await showSearch<_ServiceSearchResult?>(
        context: context,
        delegate: CatalogSearchDelegate<_ServiceSearchResult>(
          items: searchItems,
          titleFor: (item) => item.service.name,
          subtitleFor: (item) => '${item.category} • ${item.service.duration}',
        ),
      );
      if (selected != null && context.mounted) {
        selectService(selected.category, selected.service);
      }
    }

    return AppPage(
      title: AppStrings.chooseServices,
      maxWidth: 900,
      actions: [SearchActionButton(onPressed: searchServices)],
      child: ListView.separated(
        padding: EdgeInsets.all(R.pad(context)),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final entry = categories[index];
          return _CategoryAccordion(
            title: entry.key,
            services: entry.value,
            initiallyExpanded:
                entry.key == (initialCategory ?? AppStrings.categoryHairCut),
            selectedNames: selectedNames,
            onSelect: (service) {
              selectService(entry.key, service);
            },
          );
        },
      ),
    );
  }
}

class _ServiceSearchResult {
  final String category;
  final Service service;

  const _ServiceSearchResult(this.category, this.service);
}

class _CategoryAccordion extends StatefulWidget {
  final String title;
  final List<Service> services;
  final bool initiallyExpanded;
  final Set<String> selectedNames;
  final ValueChanged<Service> onSelect;

  const _CategoryAccordion({
    required this.title,
    required this.services,
    required this.initiallyExpanded,
    required this.selectedNames,
    required this.onSelect,
  });

  @override
  State<_CategoryAccordion> createState() => _CategoryAccordionState();
}

class _CategoryAccordionState extends State<_CategoryAccordion> {
  late bool expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => expanded = !expanded),
          child: SizedBox(
            height: 58,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: AppTypography.serviceTitle.copyWith(
                        height: 1,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.disabledText,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${widget.services.length}',
                      style: AppTypography.body.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 22,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      if (expanded) ...[
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = R.cols(context, 2, 3);
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: columns,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: constraints.maxWidth < 420 ? 1.9 : 1.95,
              children: [
                for (var index = 0; index < widget.services.length; index++)
                  _ServiceTile(
                    service: widget.services[index],
                    durationLabel: widget.title == AppStrings.categoryHairCut
                        ? (widget.services[index].name == AppStrings.hairWash
                              ? AppStrings.duration60Minutes
                              : AppStrings.duration45To60Minutes)
                        : widget.services[index].duration,
                    priceLabel: widget.title == AppStrings.categoryHairCut
                        ? (widget.services[index].name == AppStrings.hairWash
                              ? AppStrings.hairWashPrice
                              : AppStrings.haircutPriceRange)
                        : '\$${widget.services[index].price}',
                    selected:
                        widget.selectedNames.contains(
                          widget.services[index].name,
                        ) ||
                        (widget.title == AppStrings.categoryHairCut &&
                            index == 0 &&
                            !widget.services.any(
                              (service) =>
                                  widget.selectedNames.contains(service.name),
                            )),
                    onTap: () => widget.onSelect(widget.services[index]),
                  ),
              ],
            );
          },
        ),
      ],
    ],
  );
}

class _ServiceTile extends StatelessWidget {
  final Service service;
  final String durationLabel;
  final String priceLabel;
  final bool selected;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.service,
    required this.durationLabel,
    required this.priceLabel,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.selectedPink : Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: selected ? kRed : AppColors.borderMedium,
        width: selected ? 1.2 : 1,
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              service.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.serviceTitle.copyWith(
                height: 1,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              durationLabel,
              maxLines: 1,
              style: AppTypography.smallBodyMedium.copyWith(
                color: kGrey,
                height: 1,
                letterSpacing: 0,
              ),
            ),
            const Spacer(),
            Text(
              priceLabel,
              style: AppTypography.amount.copyWith(height: 1, letterSpacing: 0),
            ),
          ],
        ),
      ),
    ),
  );
}
