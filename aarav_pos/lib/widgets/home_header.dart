import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import '../core/app_strings.dart';
import '../core/responsive.dart';

/// Responsive home header with a flexible brand and fixed action targets.
class HomeHeader extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback onLogout;

  const HomeHeader({
    super.key,
    required this.onRefresh,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = R.tablet(context);
    final logoSize = tablet ? 40.0 : 30.0;
    final actionSize = tablet ? 48.0 : 40.0;
    final iconSize = tablet ? 22.0 : 18.0;

    return Row(
      children: [
        Expanded(
          child: FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Logo(size: logoSize),
          ),
        ),
        const SizedBox(width: 8),
        _HeaderAction(
          icon: Icons.refresh,
          tooltip: AppStrings.refresh,
          onPressed: onRefresh,
          buttonSize: actionSize,
          iconSize: iconSize,
        ),
        const SizedBox(width: 8),
        _HeaderAction(
          icon: Icons.logout,
          tooltip: AppStrings.logOut,
          onPressed: onLogout,
          buttonSize: actionSize,
          iconSize: iconSize,
        ),
      ],
    );
  }
}

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double buttonSize;
  final double iconSize;

  const _HeaderAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.buttonSize,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: buttonSize,
    child: IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: iconSize),
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        shape: const CircleBorder(),
        side: const BorderSide(color: AppColors.homeHeaderBorder),
        backgroundColor: AppColors.homeHeaderSurface,
      ),
    ),
  );
}
