import 'dart:math';

import 'package:better_muslim/core/quran/ayah_key.dart';
import 'package:better_muslim/core/quran/quran_assets.dart';

class VerseOfDay {
  const VerseOfDay({
    required this.key,
    required this.surah,
    required this.text,
    required this.translation,
  });

  final AyahKey key;
  final QuranSurah surah;
  final String text;
  final String translation;
}

/// knuth's multiplier, so days next to each other land far apart in the list
const _spread = 2654435761;
const _wrap = 0x100000000;

/// true gives a new ayah on each cold start, false the same one all day on every phone
const randomEveryOpen = false;

/// picked once a launch, so coming back from the background keeps the ayah
final launchSeed = Random().nextInt(_wrap);

/// a new ayah each day, the same one all day for the same [seed]
AyahKey verseOfDay(DateTime date, List<AyahKey> candidates, {int seed = 0}) {
  final day = date.year * 10000 + date.month * 100 + date.day;
  return candidates[(day * _spread + seed) % _wrap % candidates.length];
}
