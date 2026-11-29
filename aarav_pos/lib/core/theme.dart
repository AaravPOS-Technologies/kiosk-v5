import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

const kRed = AppColors.primaryRed;
const kBg = AppColors.pageBackground;
const kPink = AppColors.softPink;
const kGrey = AppColors.grey;

ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  fontFamily: AppTypography.fontFamily,
  colorScheme: ColorScheme.fromSeed(seedColor: kRed, primary: kRed),
  scaffoldBackgroundColor: kBg,
  textTheme: ThemeData.light().textTheme.apply(
    fontFamily: AppTypography.fontFamily,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: kBg,
    elevation: 0,
    scrolledUnderElevation: 0,
  ),
);
