import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({super.key});
  @override
  Widget build(BuildContext context) => const CardBox(
    border: AppColors.border,
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: kRed,
          child: Icon(Icons.storefront, color: Colors.white),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.shopName, style: AppTypography.bodyStrong),
              Text(AppStrings.shopAddress, style: AppTypography.captionSmall),
            ],
          ),
        ),
      ],
    ),
  );
}

String formatMoney(num v) => '\$${v.toStringAsFixed(2)}';

Widget orderRow(String a, String b, {bool big = false}) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 5),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Flexible(
        child: Text(a, style: AppTypography.summaryLabel(emphasized: big)),
      ),
      Text(b, style: AppTypography.summaryValue(emphasized: big)),
    ],
  ),
);
