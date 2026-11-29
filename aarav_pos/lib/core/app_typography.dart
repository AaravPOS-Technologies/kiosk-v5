import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Shared Poppins text styles for consistent type across the booking flow.
abstract final class AppTypography {
  static const fontFamily = 'Poppins';

  static const display = TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: FontWeight.w700,
  );
  static const screenTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static const sectionTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const serviceTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static const professionalName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );
  static const cardTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  static const cardTitleStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const homeTileTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );
  static const body = TextStyle(fontFamily: fontFamily, fontSize: 14);
  static const bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  static const bodyStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const smallBody = TextStyle(fontFamily: fontFamily, fontSize: 12);
  static const smallBodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static const caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    color: AppColors.grey,
  );
  static const captionRed = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    color: AppColors.primaryRed,
  );
  static const captionSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    color: AppColors.grey,
  );
  static const slotLabel = TextStyle(fontFamily: fontFamily, fontSize: 10);
  static const label = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    color: AppColors.grey,
    fontWeight: FontWeight.w500,
  );
  static const eyebrow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static const sectionEyebrow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static const guestActionTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );
  static const guestActionChip = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    color: AppColors.primaryRed,
    fontWeight: FontWeight.w600,
  );
  static const calendarWeekday = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static TextStyle calendarDay({
    required Color color,
    required bool selected,
  }) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    color: color,
    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
  );
  static const chip = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );
  static const amount = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const amountLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );
  static const policyHeading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static const sectionLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static const input = TextStyle(fontFamily: fontFamily, fontSize: 16);
  static const compactInput = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 1,
  );
  static const bodyMuted = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    color: AppColors.grey,
  );

  static TextStyle homeWelcome({required bool tablet}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: tablet ? 36 : 30,
    fontWeight: FontWeight.w700,
  );

  static TextStyle homePrompt({required bool tablet}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: tablet ? 15 : 14,
    color: Colors.black54,
  );

  static TextStyle logoName(double size) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size * .9,
    fontWeight: FontWeight.w600,
  );

  static TextStyle logoSuffix(double size) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size * .35,
    fontWeight: FontWeight.w600,
  );

  static TextStyle avatarInitials(double size) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size * .3,
    fontWeight: FontWeight.w600,
  );

  static TextStyle summaryLabel({required bool emphasized}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: emphasized ? 18 : 13,
    color: emphasized ? Colors.black : AppColors.grey,
    fontWeight: emphasized ? FontWeight.w600 : null,
  );

  static TextStyle summaryValue({required bool emphasized}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: emphasized ? 18 : 13,
    fontWeight: FontWeight.w600,
  );
}
