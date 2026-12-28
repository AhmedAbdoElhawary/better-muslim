<p align="center">
  <img src="docs/images/banner.png" alt="Better Muslim, everything a Muslim needs in one app" width="100%">
</p>

<h1 align="center">Better Muslim</h1>

<p align="center">
  Prayer times, Quran, azkar and qibla under a sky that follows the real sun.<br>
  Free, no ads, no account, and it works offline.
</p>

<p align="center">
  <a href="https://github.com/AhmedAbdoElhawary/better-muslim/releases/latest"><img src="https://img.shields.io/github/v/release/AhmedAbdoElhawary/better-muslim?label=release&color=0F4A3C" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Flutter-3.50-0F4A3C" alt="Flutter 3.50">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-all%20rights%20reserved-B08D4C" alt="All rights reserved"></a>
</p>

<p align="center">
  <img src="docs/images/home.webp" alt="Home, the next prayer and the widgets" width="24%">
  <img src="docs/images/quran.webp" alt="The Mushaf with Tajweed colors and recitation" width="24%">
  <img src="docs/images/qibla.webp" alt="The Qibla compass, aligned" width="24%">
  <img src="docs/images/prayer-log.webp" alt="The prayer log" width="24%">
</p>

**Android:** in closed testing on Google Play. **iOS:** not released yet.
The app is in Arabic and English, the screenshots are from the Arabic one.

## What it does

- **Prayer:** times worked out on the phone, the adhan or a soft tone for each prayer, a prayer log
  and a list of the ones to make up.
- **Quran:** the Mushaf page by page, more than 40 reciters, translation, tafsir, bookmarks, notes
  and ayahs shared as an image.
- **Qibla:** a true north compass with a gentle haptic when you face it.
- **Azkar and duas:** morning and evening azkar, tasbih, and duas with their sources.
- **Around the phone:** home screen widgets, a countdown to the next prayer and the Hijri calendar.
- **Look:** 8 themes, each in light and dark.

## The AI software factory behind it

Better Muslim is a real app, and it's also how I test one question: how far can AI agents take a
mobile app?

I built an AI software factory around it. Agents take each feature through the whole software cycle:
spec, plan, code, tests, release and crash fixes. I make the decisions, review the work and ship it.
The goal is to learn where AI is strong in mobile engineering and where it still breaks.

The trail is all here:

| Step | Where |
| --- | --- |
| Specs, plans and tickets | [specs/](specs) |
| Decisions and why | [docs/adr/](docs/adr) |
| Rules every change has to follow | [constitution.md](.specify/memory/constitution.md) |
| The same rules as a test | [architecture_test.dart](test/architecture_test.dart) |
| CI, releases and hotfixes | [RELEASES.md](.github/RELEASES.md) |

## Privacy

Your location, prayer log, notes and what you read stay on your phone, in an encrypted database.
There is no backend. Crash reports carry none of that, and you can turn them off. The full text is in
the [privacy policy](https://ahmedabdoelhawary.github.io/better-muslim-content/privacy/).

## How it's built

Flutter, Riverpod, GoRouter and drift, with Kotlin and Swift for the adhan, the widgets and the Live
Activity.

```
lib/core/       what features share: prayer times, location, database, design system
lib/features/   one folder per feature, no feature imports another
packages/       native plugins: the adhan alarms and the widgets
test/           unit, widget and architecture tests
```

Every pull request has to pass the analyzer, the tests, a coverage gate and an Android build. Tags
and releases are made only by CI.

```bash
flutter run --flavor dev -t lib/main_dev.dart --dart-define-from-file=dart_define/dev.json
```

## Contributing

Bug reports, ideas and corrections are welcome, above all for the Quran, azkar or prayer times. Start
with [CONTRIBUTING.md](CONTRIBUTING.md). For a security problem, see [SECURITY.md](SECURITY.md).

## Credits

- [King Fahd Glorious Quran Printing Complex](https://qurancomplex.gov.sa), the Mushaf fonts
- [Tanzil](https://tanzil.net), translations and tafsir
- [EveryAyah](https://everyayah.com) and [mp3quran](https://mp3quran.net), recitation
- [Hisn al-Muslim](https://www.hisnmuslim.com), dua audio
- [Quranic Arabic Corpus](https://corpus.quran.com), word roots, GNU GPL
- [GeoNames](https://www.geonames.org), place names, CC BY 4.0

## License

The source is public to read, not to reuse. All rights reserved, building or running it needs my
written permission. See [LICENSE](LICENSE).

Made by [Ahmed Abdo Elhawary](https://www.linkedin.com/in/ahmedabdoelhawary/).
