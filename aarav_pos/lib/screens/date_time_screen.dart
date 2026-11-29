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

class DateTimeScreen extends StatefulWidget {
  const DateTimeScreen({super.key});

  @override
  State<DateTimeScreen> createState() => _DateTimeScreenState();
}

class _DateTimeScreenState extends State<DateTimeScreen> {
  late DateTime visibleMonth = DateTime(
    DateTime.now().year,
    DateTime.now().month,
  );

  @override
  Widget build(BuildContext context) {
    final st = context.watch<BookingBloc>().state;
    final bloc = context.read<BookingBloc>();
    final tab = R.tablet(context);
    final datePicker = _CalendarMonth(
      month: visibleMonth,
      selected: st.date,
      onMonthChanged: (month) => setState(() => visibleMonth = month),
      onDateSelected: (date) {
        bloc.add(BookingDateSelected(date));
        setState(() => visibleMonth = DateTime(date.year, date.month));
      },
      onToday: () {
        final today = DateTime.now();
        final chosen = _nextAvailableDate(today);
        bloc.add(BookingDateSelected(chosen));
        setState(() => visibleMonth = DateTime(chosen.year, chosen.month));
      },
    );

    final cards = [
      for (var gi = 0; gi < st.guests.length; gi++)
        for (final line in st.guests[gi].lines)
          _SlotCard(
            st.guests[gi],
            line,
            st.times[gi],
            (t) => bloc.add(BookingTimeSelected(guestIndex: gi, time: t)),
          ),
    ];

    return AppPage(
      title: AppStrings.selectDateAndTime,
      maxWidth: 960,
      bottom: PrimaryButton(
        AppStrings.continueLabel,
        onTap: st.timesDone
            ? () => Navigator.pushNamed(context, '/overview')
            : null,
      ),
      child: tab
          ? Padding(
              padding: EdgeInsets.all(R.pad(context)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: SingleChildScrollView(child: datePicker),
                  ),
                  const SizedBox(width: 24),
                  Expanded(flex: 6, child: ListView(children: cards)),
                ],
              ),
            )
          : ListView(
              padding: EdgeInsets.all(R.pad(context)),
              children: [
                datePicker,
                const SizedBox(height: 16),
                Text(
                  '${AppStrings.weekdays[st.date.weekday - 1]}, ${AppStrings.months[st.date.month - 1]} ${st.date.day}',
                  style: AppTypography.bodyStrong,
                ),
                const SizedBox(height: 8),
                ...cards,
              ],
            ),
    );
  }
}

class _CalendarMonth extends StatelessWidget {
  final DateTime month;
  final DateTime selected;
  final ValueChanged<DateTime> onMonthChanged;
  final ValueChanged<DateTime> onDateSelected;
  final VoidCallback onToday;
  const _CalendarMonth({
    required this.month,
    required this.selected,
    required this.onMonthChanged,
    required this.onDateSelected,
    required this.onToday,
  });

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month, 1);
    final dayCount = DateTime(month.year, month.month + 1, 0).day;
    final offset = firstDay.weekday % 7;
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final dates = [
      for (var index = 0; index < 42; index++)
        index < offset || index >= offset + dayCount
            ? null
            : DateTime(month.year, month.month, index - offset + 1),
    ];
    bool sameDate(DateTime a, DateTime b) =>
        a.year == b.year && a.month == b.month && a.day == b.day;
    bool unavailable(DateTime date) =>
        date.isBefore(todayOnly) ||
        date.weekday == DateTime.thursday ||
        date.weekday == DateTime.saturday ||
        date.weekday == DateTime.sunday;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${AppStrings.months[month.month - 1]} ${month.year}',
                style: AppTypography.sectionTitle,
              ),
            ),
            TextButton(
              onPressed: onToday,
              style: TextButton.styleFrom(
                foregroundColor: kGrey,
                shape: const StadiumBorder(),
                side: const BorderSide(color: AppColors.borderLight),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                minimumSize: const Size(0, 34),
              ),
              child: const Text(
                AppStrings.today,
                style: AppTypography.smallBody,
              ),
            ),
            const SizedBox(width: 8),
            for (final direction in [-1, 1]) ...[
              IconButton(
                onPressed: () => onMonthChanged(
                  DateTime(month.year, month.month + direction),
                ),
                icon: Icon(
                  direction < 0 ? Icons.chevron_left : Icons.chevron_right,
                  size: 20,
                ),
                style: IconButton.styleFrom(
                  fixedSize: const Size.square(34),
                  side: const BorderSide(color: AppColors.borderLight),
                  shape: const CircleBorder(),
                  padding: EdgeInsets.zero,
                ),
              ),
              if (direction < 1) const SizedBox(width: 4),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final day in AppStrings.dateTimeWeekdayInitials)
              Expanded(
                child: Center(
                  child: Text(day, style: AppTypography.calendarWeekday),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dates.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            final date = dates[index];
            if (date == null) return const SizedBox.shrink();
            final isDisabled = unavailable(date);
            final isSelected = sameDate(date, selected);
            return Center(
              child: _CalendarDay(
                date: date,
                selected: isSelected,
                disabled: isDisabled,
                onTap: () => onDateSelected(date),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CalendarDay extends StatelessWidget {
  final DateTime date;
  final bool selected;
  final bool disabled;
  final VoidCallback onTap;
  const _CalendarDay({
    required this.date,
    required this.selected,
    required this.disabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: disabled ? null : onTap,
    child: SizedBox(
      width: 38,
      height: 38,
      child: CustomPaint(
        painter: disabled ? const _UnavailableDayPainter() : null,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: disabled ? Colors.transparent : (selected ? kRed : kRed),
            border: selected
                ? Border.all(color: Colors.white, width: 1.5)
                : null,
          ),
          child: Text(
            '${date.day}',
            style: AppTypography.calendarDay(
              color: disabled ? AppColors.disabledText : Colors.white,
              selected: selected,
            ),
          ),
        ),
      ),
    ),
  );
}

class _UnavailableDayPainter extends CustomPainter {
  const _UnavailableDayPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.unavailableDayLine
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(size.width * .15, size.height * .25),
      Offset(size.width * .85, size.height * .9),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * .3, size.height * .1),
      Offset(size.width * .9, size.height * .65),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

DateTime _nextAvailableDate(DateTime date) {
  var next = DateTime(date.year, date.month, date.day);
  while (next.weekday == DateTime.thursday ||
      next.weekday == DateTime.saturday ||
      next.weekday == DateTime.sunday) {
    next = next.add(const Duration(days: 1));
  }
  return next;
}

class _SlotCard extends StatefulWidget {
  final Guest g;
  final Line line;
  final String? selected;
  final void Function(String) onPick;
  const _SlotCard(this.g, this.line, this.selected, this.onPick);
  @override
  State<_SlotCard> createState() => _SlotCardState();
}

class _SlotCardState extends State<_SlotCard> {
  bool all = false;
  @override
  Widget build(BuildContext context) {
    String fmt(int m) {
      final h = m ~/ 60;
      return '${h % 12 == 0 ? 12 : h % 12}:${(m % 60).toString().padLeft(2, '0')} ${h < 12 ? AppStrings.am : AppStrings.pm}';
    }

    final times = [for (var m = 600; m < (all ? 1080 : 765); m += 15) fmt(m)];
    final l = widget.line;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Container(
                height: 62,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: kBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    ProfessionalAvatar(l.pro, size: 38),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.pro.name, style: AppTypography.bodyStrong),
                          Text(
                            '${l.service.name}${AppStrings.serviceLineSeparator}'
                            '${l.service.duration}',
                            style: AppTypography.caption,
                          ),
                        ],
                      ),
                    ),
                    StatusChip(
                      widget.g.primary ? AppStrings.you : AppStrings.guest,
                      widget.g.primary ? kRed : Colors.black26,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = (constraints.maxWidth - 24) / 4;
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final t in times)
                        _Slot(
                          t,
                          width: width,
                          selected: widget.selected == t,
                          disabled: t == AppStrings.disabledTimeSlot,
                          onTap: () => widget.onPick(t),
                        ),
                      if (!all)
                        _Slot(
                          AppStrings.showAll,
                          width: width,
                          onTap: () => setState(() => all = true),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Slot extends StatelessWidget {
  final String t;
  final double width;
  final bool selected, disabled;
  final VoidCallback onTap;
  const _Slot(
    this.t, {
    this.selected = false,
    this.disabled = false,
    required this.width,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: disabled ? null : onTap,
    child: Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 9),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: disabled
            ? AppColors.disabledSurface
            : (selected ? kPink : Colors.white),
        border: Border.all(color: selected ? kRed : AppColors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        t,
        style: AppTypography.slotLabel.copyWith(
          color: disabled ? Colors.black26 : Colors.black,
          decoration: disabled ? TextDecoration.lineThrough : null,
        ),
      ),
    ),
  );
}
