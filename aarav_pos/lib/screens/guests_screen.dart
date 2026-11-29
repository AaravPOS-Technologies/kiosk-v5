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
import '../widgets/booking_components.dart';

class GuestsScreen extends StatelessWidget {
  const GuestsScreen({super.key});

  void _addGuest(BuildContext context) {
    final c = TextEditingController();
    final bloc = context.read<BookingBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      constraints: const BoxConstraints(maxWidth: 600),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  AppStrings.addGuest,
                  style: AppTypography.bodyStrong,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close, size: 18),
                ),
              ],
            ),
            const Text(AppStrings.fullNameRequired, style: AppTypography.label),
            const SizedBox(height: 6),
            TextField(
              controller: c,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              AppStrings.add,
              onTap: () {
                if (c.text.trim().isEmpty) return;
                bloc.add(GuestAdded(c.text.trim()));
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = context.watch<BookingBloc>().state;
    final bloc = context.read<BookingBloc>();
    final pagePadding = R.pad(context);
    final pageWidth = MediaQuery.sizeOf(context).width;
    final contentWidth = pageWidth < 640 ? pageWidth : 640.0;
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          AppStrings.addGuestAndServices,
          style: AppTypography.screenTitle,
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: contentWidth,
          child: ListView(
            padding: EdgeInsets.all(pagePadding),
            children: [
              for (var gi = 0; gi < st.guests.length; gi++) ...[
                _GuestCard(
                  gi,
                  st.guests[gi],
                  () => bloc.add(GuestRemoved(gi)),
                  (li) =>
                      bloc.add(ServiceRemoved(guestIndex: gi, lineIndex: li)),
                ),
                const SizedBox(height: 12),
              ],
              CardBox(
                border: AppColors.borderMedium,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                onTap: () => _addGuest(context),
                child: Row(
                  children: [
                    const Icon(Icons.person_add_alt_1, color: kRed),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.addGuestCta,
                            style: AppTypography.guestActionTitle,
                          ),
                          Text(
                            AppStrings.guestServicesDescription,
                            style: AppTypography.label,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: kPink,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        AppStrings.add,
                        style: AppTypography.guestActionChip,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          heightFactor: 1,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.footerBorder)),
            ),
            child: SizedBox(
              width: contentWidth,
              child: Padding(
                padding: EdgeInsets.all(pagePadding),
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '\$${st.subtotal}.00',
                          style: AppTypography.amountLarge,
                        ),
                        Text(
                          AppStrings.bookingSummary(
                            st.count,
                            st.durationMinutes,
                          ),
                          style: AppTypography.caption,
                        ),
                      ],
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: PrimaryButton(
                        AppStrings.continueLabel,
                        onTap: st.count == 0
                            ? null
                            : () => Navigator.pushNamed(context, '/datetime'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestCard extends StatelessWidget {
  final int gi;
  final Guest g;
  final VoidCallback onDelete;
  final void Function(int) onRemove;
  const _GuestCard(this.gi, this.g, this.onDelete, this.onRemove);
  @override
  Widget build(BuildContext context) {
    final accent = g.primary ? kRed : Colors.black26;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderMedium),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            g.primary
                                ? AppStrings.primaryGuest
                                : AppStrings.numberedGuest(gi),
                            style: AppTypography.eyebrow.copyWith(
                              color: g.primary ? kRed : kGrey,
                            ),
                          ),
                          Text(g.name, style: AppTypography.cardTitleStrong),
                          Text(
                            AppStrings.guestCardSummary(
                              g.lines.length,
                              g.durationMinutes,
                              g.professionalCount,
                            ),
                            style: AppTypography.smallBody.copyWith(
                              color: kGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (g.primary)
                      StatusChip(AppStrings.you, kRed)
                    else ...[
                      StatusChip(AppStrings.guest, Colors.black26),
                      IconButton(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete_outline, color: kRed),
                      ),
                    ],
                  ],
                ),
              ),
              for (var i = 0; i < g.lines.length; i++) ...[
                _ProfessionalLine(line: g.lines[i]),
                _GuestServiceLine(
                  line: g.lines[i],
                  canRemove: g.primary,
                  onRemove: () => onRemove(i),
                ),
              ],
              const Divider(height: 1),
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, '/services', arguments: gi),
                child: SizedBox(
                  height: 54,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        const Icon(Icons.add, color: kRed, size: 24),
                        const SizedBox(width: 12),
                        Text(
                          g.primary
                              ? AppStrings.addServiceForYou
                              : AppStrings.addService,
                          style: AppTypography.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: SizedBox(width: 3, child: ColoredBox(color: accent)),
          ),
        ],
      ),
    );
  }
}

class _ProfessionalLine extends StatelessWidget {
  final Line line;
  const _ProfessionalLine({required this.line});

  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: Row(
      children: [
        ProfessionalAvatar(line.pro, size: 38),
        const SizedBox(width: 10),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: AppTypography.smallBody.copyWith(color: kGrey),
              children: [
                const TextSpan(text: AppStrings.professionalWith),
                TextSpan(text: line.pro.name, style: AppTypography.bodyStrong),
                TextSpan(
                  text: '${AppStrings.listSeparator}${line.service.duration}',
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

class _GuestServiceLine extends StatelessWidget {
  final Line line;
  final bool canRemove;
  final VoidCallback onRemove;
  const _GuestServiceLine({
    required this.line,
    required this.canRemove,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 74),
    padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(line.service.name, style: AppTypography.bodyStrong),
              const SizedBox(height: 3),
              Text(
                line.service.duration,
                style: AppTypography.smallBody.copyWith(color: kGrey),
              ),
            ],
          ),
        ),
        Text('\$${line.service.price}.00', style: AppTypography.bodyStrong),
        if (canRemove)
          IconButton(
            onPressed: onRemove,
            padding: const EdgeInsets.only(left: 12),
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            icon: const Icon(
              Icons.remove_circle_outline,
              color: AppColors.removeIcon,
              size: 22,
            ),
          ),
      ],
    ),
  );
}
