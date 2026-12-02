import 'dart:math' as math;

import 'package:better_muslim/core/prayer_times/day_times.dart';
import 'package:better_muslim/core/resources/dimensions_manager.dart';
import 'package:better_muslim/core/resources/theme_manager.dart';
import 'package:better_muslim/core/widgets/mushaf_star.dart';
import 'package:better_muslim/features/notifications/presentation/view/widgets/adhan_sky.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// the sun in its own row, its glow fades inside the row so nothing sits on it. maghrib sets on
/// the horizon, fajr and isha have home's three night stars
class AdhanSun extends StatelessWidget {
  const AdhanSun({required this.prayer, super.key});

  final Prayer prayer;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _AdhanSunPainter(
          prayer: prayer,
          sun: context.getColor(ThemeEnum.sun),
          horizon: context.getColor(adhanText(prayer)),
          scale: ScreenUtil().radius(1),
        ),

        /// a child, so the page's IntrinsicHeight counts the row
        child: ConstrainedBox(
          constraints: BoxConstraints.tightFor(
            width: double.infinity,
            height: (SizeManager.adhanSun + SpaceManager.adhanSunGlow * 2).r,
          ),
        ),
      ),
    );
  }
}

class _AdhanSunPainter extends CustomPainter {
  _AdhanSunPainter({
    required this.prayer,
    required this.sun,
    required this.horizon,
    required this.scale,
  });

  final Prayer prayer;
  final Color sun;
  final Color horizon;

  /// the .r factor, the sizes are the mockup's points
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final halo = Rect.fromCircle(center: center, radius: size.height / 2);
    canvas.drawOval(
      halo,
      Paint()
        ..shader = RadialGradient(colors: [sun.withValues(alpha: .45), sun.withValues(alpha: 0)])
            .createShader(halo),
    );

    if (prayer == Prayer.fajr || prayer == Prayer.isha) {
      for (var i = 0; i < 3; i++) {
        final a = -math.pi / 2 + i * 2 * math.pi / 3;
        canvas.drawPath(
          mushafStar(
            center + Offset(math.cos(a), math.sin(a)) * SizeManager.adhanNightStarSpread * scale,
            SizeManager.adhanNightStar * scale,
          ),
          Paint()..color = sun,
        );
      }
      return;
    }

    final radius = SizeManager.adhanSun / 2 * scale;
    if (prayer != Prayer.maghrib) {
      canvas.drawCircle(center, radius, Paint()..color = sun);
      return;
    }

    /// the sun sets behind the horizon
    canvas
      ..drawRect(
        Rect.fromLTWH(0, center.dy, size.width, SizeManager.adhanHorizon),
        Paint()..color = horizon.withValues(alpha: .35),
      )
      ..save()
      ..clipRect(Rect.fromLTWH(0, 0, size.width, center.dy))
      ..drawCircle(center, radius, Paint()..color = sun)
      ..restore();
  }

  @override
  bool shouldRepaint(_AdhanSunPainter old) =>
      old.prayer != prayer || old.sun != sun || old.horizon != horizon || old.scale != scale;
}
