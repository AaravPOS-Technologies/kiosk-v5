import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../features/booking/domain/entities/booking_entities.dart';
import '../core/app_typography.dart';

class ProfessionalAvatar extends StatelessWidget {
  final Pro pro;
  final double size;
  const ProfessionalAvatar(this.pro, {super.key, this.size = 48});
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      border: Border.all(color: _professionalAccent(pro.accent), width: 3),
    ),
    child: ClipOval(
      child: Image.asset(
        pro.imagePath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          alignment: Alignment.center,
          color: _professionalAccent(pro.accent).withValues(alpha: .15),
          child: Text(pro.initials, style: AppTypography.avatarInitials(size)),
        ),
      ),
    ),
  );
}

Color _professionalAccent(ProfessionalAccent accent) => switch (accent) {
  ProfessionalAccent.green => AppColors.proJerry,
  ProfessionalAccent.blue => AppColors.proTom,
  ProfessionalAccent.orange => AppColors.proMoody,
  ProfessionalAccent.purple => AppColors.proMiracle,
  ProfessionalAccent.yellow => AppColors.proRoger,
  ProfessionalAccent.teal => AppColors.proMike,
};

class StatusChip extends StatelessWidget {
  final String t;
  final Color bg;
  const StatusChip(this.t, this.bg, {super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(t, style: AppTypography.chip.copyWith(color: Colors.white)),
  );
}
