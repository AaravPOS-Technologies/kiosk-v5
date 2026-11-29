import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/booking/presentation/bloc/booking_bloc.dart';
import '../features/booking/presentation/bloc/booking_event.dart';
import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../widgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final tab = R.tablet(context);
    final walk = _Tile(
      AppStrings.walkIn,
      AppStrings.getServiceToday,
      Icons.directions_walk,
      true,
      () => Navigator.pushNamed(context, '/pros'),
    );
    final book = _Tile(
      AppStrings.bookAppointment,
      AppStrings.scheduleNewService,
      Icons.calendar_month,
      false,
      () => Navigator.pushNamed(context, '/pros'),
    );
    final horizontalPadding = tab
        ? _HomeLayout.tabletSidePadding
        : _HomeLayout.mobileSidePadding;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: horizontalPadding,
        toolbarHeight: _HomeLayout.toolbarHeight,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Padding(
          padding: EdgeInsets.only(right: horizontalPadding),
          child: HomeHeader(
            onRefresh: () =>
                context.read<BookingBloc>().add(const BookingDataRefreshed()),
            onLogout: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (_) => false,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Body(
          maxWidth: 800,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              12,
              horizontalPadding,
              R.pad(context),
            ),
            child: Column(
              children: [
                SizedBox(height: tab ? 72 : _HomeLayout.welcomeTopSpacing),
                Text(
                  AppStrings.welcome,
                  style: AppTypography.homeWelcome(tablet: tab),
                ),
                Text(
                  AppStrings.homePrompt,
                  style: AppTypography.homePrompt(tablet: tab),
                ),
                SizedBox(height: tab ? 48 : _HomeLayout.cardsTopSpacing),
                if (tab)
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: walk),
                        const SizedBox(width: 20),
                        Expanded(child: book),
                      ],
                    ),
                  )
                else ...[
                  walk,
                  const SizedBox(height: _HomeLayout.tileGap),
                  book,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeLayout {
  static const toolbarHeight = 64.0;
  static const mobileSidePadding = 12.0;
  static const tabletSidePadding = 24.0;
  static const welcomeTopSpacing = 64.0;
  static const cardsTopSpacing = 36.0;
  static const tileMinHeight = 145.0;
  static const tileGap = 16.0;
}

class _Tile extends StatelessWidget {
  final String title, sub;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;
  const _Tile(this.title, this.sub, this.icon, this.filled, this.onTap);
  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : Colors.black;
    return Container(
      constraints: const BoxConstraints(minHeight: _HomeLayout.tileMinHeight),
      decoration: BoxDecoration(
        color: filled ? kRed : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            if (filled)
              const Positioned.fill(
                child: CustomPaint(painter: _WalkInPatternPainter()),
              ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: filled ? Colors.white : kRed,
                            child: Icon(
                              icon,
                              color: filled ? kRed : Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: AppTypography.homeTileTitle.copyWith(
                                    color: fg,
                                  ),
                                ),
                                Text(
                                  sub,
                                  style: AppTypography.body.copyWith(
                                    color: filled
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: filled ? Colors.white : kRed,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.chevron_right,
                            size: 16,
                            color: filled ? kRed : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WalkInPatternPainter extends CustomPainter {
  const _WalkInPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const cell = 34.0;
    final paint = Paint()..color = Colors.white.withValues(alpha: .055);
    for (var row = 0; row * cell < size.height; row++) {
      for (var column = 0; column * cell < size.width; column++) {
        if ((row + column).isEven) {
          canvas.drawRect(
            Rect.fromLTWH(column * cell, row * cell, cell, cell),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
