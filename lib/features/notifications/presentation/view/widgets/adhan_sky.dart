import 'package:better_muslim/core/prayer_times/day_times.dart';
import 'package:better_muslim/core/resources/design/bm_sky.dart';
import 'package:better_muslim/core/resources/theme_manager.dart';
import 'package:better_muslim/core/resources/theme_sky.dart';
import 'package:better_muslim/core/settings/appearance.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

BmSkyState adhanSkyState(Prayer prayer) => switch (prayer) {
  Prayer.fajr => BmSkyState.fajr,
  Prayer.dhuhr => BmSkyState.dhuhr,
  Prayer.asr => BmSkyState.asr,
  Prayer.maghrib => BmSkyState.maghrib,
  Prayer.isha => BmSkyState.isha,
};

/// the text on the sky, as home's header picks it
ThemeEnum adhanText(Prayer prayer) =>
    bmSkyIsBright(adhanSkyState(prayer)) ? ThemeEnum.onSkyBright : ThemeEnum.onSky;

ThemeEnum adhanMuted(Prayer prayer) =>
    bmSkyIsBright(adhanSkyState(prayer)) ? ThemeEnum.onSkyBright : ThemeEnum.onSkyMuted;

/// the theme's sky of the prayer's own moment
class AdhanSky extends ConsumerWidget {
  const AdhanSky({required this.prayer, super.key});

  final Prayer prayer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stops = themeSky(ref.watch(themeIdProvider))[adhanSkyState(prayer)]!;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [stops.top, stops.mid, stops.bottom],
        ),
      ),
    );
  }
}
