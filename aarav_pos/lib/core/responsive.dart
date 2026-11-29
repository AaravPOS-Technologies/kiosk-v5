import 'package:flutter/material.dart';

import 'app_colors.dart';

import 'app_assets.dart';
import 'app_strings.dart';
import 'app_typography.dart';
import 'theme.dart';

/// Breakpoint helpers: tablet >= 600dp.
class R {
  static bool tablet(BuildContext c) => MediaQuery.sizeOf(c).width >= 600;
  static int cols(BuildContext c, int mobile, int tab) =>
      tablet(c) ? tab : mobile;
  static double pad(BuildContext c) => tablet(c) ? 24 : 16;
}

/// Centers content and caps its width on large screens.
class Body extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const Body({super.key, required this.child, this.maxWidth = 720});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth < maxWidth
          ? constraints.maxWidth
          : maxWidth;
      return Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: width,
          height: constraints.maxHeight,
          child: child,
        ),
      );
    },
  );
}

class AppPage extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? bottom;
  final double maxWidth;
  final List<Widget> actions;
  const AppPage({
    super.key,
    required this.title,
    required this.child,
    this.bottom,
    this.maxWidth = 720,
    this.actions = const [],
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BackButton(),
      title: Text(title, style: AppTypography.screenTitle),
      actions: actions,
      actionsPadding: EdgeInsets.only(right: R.pad(context)),
    ),
    body: ColoredBox(
      color: kBg,
      child: Body(maxWidth: maxWidth, child: child),
    ),
    bottomNavigationBar: bottom == null
        ? null
        : LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth < maxWidth
                  ? constraints.maxWidth
                  : maxWidth;
              return ColoredBox(
                color: Colors.white,
                child: SafeArea(
                  top: false,
                  child: Align(
                    alignment: Alignment.topCenter,
                    heightFactor: 1,
                    child: SizedBox(
                      width: width,
                      child: Padding(
                        padding: EdgeInsets.all(R.pad(context)),
                        child: bottom,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
  );
}

class SearchActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  const SearchActionButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: AppStrings.search,
    onPressed: onPressed,
    icon: const Icon(Icons.search, size: 22),
    style: IconButton.styleFrom(
      fixedSize: const Size.square(44),
      shape: const CircleBorder(),
      side: const BorderSide(color: AppColors.searchBorder),
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      padding: EdgeInsets.zero,
    ),
  );
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const PrimaryButton(this.label, {super.key, this.onTap});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.disabledButton,
        disabledForegroundColor: kGrey,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(label),
    ),
  );
}

class CardBox extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color? border;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  const CardBox({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.border,
    this.padding = const EdgeInsets.all(12),
    this.onTap,
  });
  @override
  Widget build(BuildContext context) => Material(
    color: color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
      side: BorderSide(color: border ?? Colors.transparent),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 32});
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      ClipOval(
        child: Image.asset(
          AppAssets.logo,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      ),
      SizedBox(width: size * .25),
      Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.brandName,
              style: AppTypography.logoName(size),
            ),
            TextSpan(
              text: AppStrings.brandSuffix,
              style: AppTypography.logoSuffix(size),
            ),
          ],
        ),
      ),
    ],
  );
}

/// The fine square grid used behind the authentication screens.
class AuthGrid extends StatelessWidget {
  const AuthGrid({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _AuthGridPainter(),
    child: const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, AppColors.gridLine, AppColors.gridEnd],
          stops: [0.42, 0.78, 1],
        ),
      ),
    ),
  );
}

class _AuthGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 36.0;
    final paint = Paint()
      ..color = AppColors.disabledSurface
      ..strokeWidth = 0.6;

    for (double x = 0; x <= size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
