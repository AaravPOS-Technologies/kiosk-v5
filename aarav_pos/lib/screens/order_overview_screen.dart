import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/booking/presentation/bloc/booking_bloc.dart';
import '../features/booking/presentation/bloc/booking_event.dart';
import '../features/booking/presentation/bloc/booking_state.dart';
import '../features/booking/domain/entities/booking_entities.dart';
import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../widgets/booking_components.dart';
import '../widgets/checkout_components.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final st = context.watch<BookingBloc>().state;
    final bloc = context.read<BookingBloc>();
    return AppPage(
      title: AppStrings.yourOrder,
      maxWidth: 640,
      bottom: PrimaryButton(
        AppStrings.continueLabel,
        onTap: () => Navigator.pushNamed(context, '/confirm'),
      ),
      child: ListView(
        padding: EdgeInsets.all(R.pad(context)),
        children: [
          const ShopCard(),
          const SizedBox(height: 12),
          for (var gi = 0; gi < st.guests.length; gi++)
            for (final line in st.guests[gi].lines) ...[
              _OrderCard(
                gi: gi,
                st: st,
                line: line,
                onTip: (p) =>
                    bloc.add(GuestTipUpdated(guestIndex: gi, percent: p)),
              ),
              const SizedBox(height: 10),
            ],
          CardBox(
            border: AppColors.border,
            child: Column(
              children: [
                orderRow(
                  AppStrings.customer,
                  st.guests
                      .where((g) => g.lines.isNotEmpty)
                      .map((g) => g.name)
                      .join(AppStrings.nameSeparator),
                ),
                orderRow(AppStrings.subtotal, formatMoney(st.subtotal)),
                orderRow(AppStrings.tip, formatMoney(st.tip)),
                orderRow(AppStrings.tax, formatMoney(st.tax)),
                const Divider(),
                orderRow(AppStrings.total, formatMoney(st.total), big: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final int gi;
  final BookingState st;
  final Line line;
  final void Function(int) onTip;
  const _OrderCard({
    required this.gi,
    required this.st,
    required this.line,
    required this.onTip,
  });
  @override
  Widget build(BuildContext context) {
    final g = st.guests[gi];
    final pct = st.tips[gi] ?? 0;
    return CardBox(
      border: AppColors.border,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ProfessionalAvatar(line.pro, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(line.pro.name, style: AppTypography.bodyStrong),
                    const Text(
                      AppStrings.stylistTitle,
                      style: AppTypography.captionSmall,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: g.primary ? kRed : Colors.black26,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  g.primary ? AppStrings.you : AppStrings.guest,
                  style: AppTypography.chip.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          orderRow(line.service.name, formatMoney(line.service.price)),
          orderRow(
            _dateTimeLabel(st.date, st.times[gi]),
            '${line.service.durationMinutes} ${AppStrings.minutesUnit}',
          ),
          orderRow(
            AppStrings.addTip,
            formatMoney(line.service.price * pct / 100),
          ),
          Row(
            children: [
              for (final p in [0, 20, 40, 60])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: OutlinedButton(
                      onPressed: () => onTip(p),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: pct == p ? kPink : null,
                        foregroundColor: Colors.black,
                        side: BorderSide(
                          color: pct == p ? kRed : AppColors.borderLight,
                        ),
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 30),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: Text(
                        p == 0 ? AppStrings.none : '$p${AppStrings.percent}',
                        style: AppTypography.smallBody,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _setCustomTip(context, onTip),
                  style: OutlinedButton.styleFrom(
                    backgroundColor:
                        pct != 0 && pct != 20 && pct != 40 && pct != 60
                        ? kPink
                        : null,
                    foregroundColor: Colors.black,
                    side: BorderSide(
                      color: pct != 0 && pct != 20 && pct != 40 && pct != 60
                          ? kRed
                          : AppColors.borderLight,
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    AppStrings.customTip,
                    style: AppTypography.slotLabel,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _dateTimeLabel(DateTime date, String? time) {
  final month = AppStrings.months[date.month - 1].substring(0, 3);
  return '$month ${date.day}${AppStrings.ordinalSuffix(date.day)}'
      '${AppStrings.atTime}'
      '${time ?? AppStrings.selectTime}';
}

Future<void> _setCustomTip(
  BuildContext context,
  ValueChanged<int> onTip,
) async {
  final controller = TextEditingController();
  final value = await showDialog<int>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text(AppStrings.customTipTitle),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(suffixText: AppStrings.percent),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        TextButton(
          onPressed: () =>
              Navigator.pop(context, int.tryParse(controller.text.trim())),
          child: const Text(AppStrings.apply),
        ),
      ],
    ),
  );
  if (value != null) onTip(value);
}
