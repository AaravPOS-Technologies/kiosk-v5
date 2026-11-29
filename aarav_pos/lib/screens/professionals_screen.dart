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

class ProsScreen extends StatelessWidget {
  const ProsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final bookingState = context.watch<BookingBloc>().state;
    final sel = bookingState.pro;
    void pick(Pro? p) {
      context.read<BookingBloc>().add(ProfessionalSelected(p));
      Navigator.pushNamed(context, '/service-categories');
    }

    return AppPage(
      title: AppStrings.chooseProfessional,
      maxWidth: 900,
      child: GridView.count(
        padding: EdgeInsets.all(R.pad(context)),
        crossAxisCount: R.cols(context, 2, 4),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.15,
        children: [
          CardBox(
            padding: EdgeInsets.zero,
            onTap: () => pick(null),
            child: CustomPaint(
              foregroundPainter: _DashedRoundedBorderPainter(),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: kRed,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.redHalo,
                            width: 3,
                          ),
                        ),
                        child: const CustomPaint(
                          painter: _ServiceShapesPainter(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        AppStrings.chooseService,
                        style: AppTypography.sectionTitle,
                      ),
                      Container(
                        width: 54,
                        height: 1.5,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        color: Colors.black26,
                      ),
                      Text(
                        AppStrings.bookWithAnyProfessional,
                        textAlign: TextAlign.center,
                        style: AppTypography.body.copyWith(
                          color: kGrey,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          for (final p in bookingState.catalog.professionals)
            CardBox(
              color: sel == p ? kPink : Colors.white,
              border: sel == p ? kRed : null,
              onTap: () => pick(p),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ProfessionalAvatar(p, size: 76),
                    const SizedBox(height: 10),
                    Text(p.name, style: AppTypography.professionalName),
                    Container(
                      width: 54,
                      height: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      color: sel == p ? kRed : Colors.black26,
                    ),
                    Text(
                      AppStrings.availableOn(p.availability),
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        color: kGrey,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DashedRoundedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          const Radius.circular(18),
        ),
      );
    final paint = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = (distance + 6).clamp(0.0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ServiceShapesPainter extends CustomPainter {
  const _ServiceShapesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final triangle = Path()
      ..moveTo(size.width * .5, size.height * .23)
      ..lineTo(size.width * .36, size.height * .48)
      ..lineTo(size.width * .64, size.height * .48)
      ..close();
    canvas.drawPath(triangle, paint);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * .28,
        size.height * .59,
        size.width * .2,
        size.height * .2,
      ),
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * .68, size.height * .69),
      size.width * .105,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
