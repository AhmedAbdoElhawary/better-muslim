# Contributing

Thanks for wanting to make Better Muslim better. This project isn't open source, so contributing
works a little differently here.

## What helps most

- **Corrections.** A wrong letter in an ayah, a dua with the wrong source, a prayer time that doesn't
  match your mosque. These come before everything else.
- **Bug reports.** Your phone, the app version and the steps that show it.
- **Translations.** Arabic or English text that reads wrong or unnatural.
- **Ideas.** Tell me the problem first, then the idea.

[Open an issue](https://github.com/AhmedAbdoElhawary/better-muslim/issues/new/choose) and pick the
form that fits. Look for an existing one first. Security problems go through
[SECURITY.md](SECURITY.md), never a public issue.

## Code

Please don't open a pull request without an issue. The [LICENSE](LICENSE) doesn't allow copying,
changing or building the code, so I have to give you written permission first.

1. Open an issue, or comment on one, and say what you want to change.
2. Wait until I agree on it and give you permission there.
3. Branch from `develop` and open the pull request into `develop`.

By sending a change you confirm it's yours to give, and you let me use, change and ship it as part of
Better Muslim under its license. You stay the author of your commits.

### Set up

You need Flutter 3.50.0, the version CI uses.

```bash
git config core.hooksPath .githooks
flutter pub get
flutter run --flavor dev -t lib/main_dev.dart --dart-define-from-file=dart_define/dev.json
```

### Before you push

```bash
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

### What I look for

- One change per pull request, as small as it can be.
- Code that looks like the code around it. The rules are in the
  [constitution](.specify/memory/constitution.md), and `test/architecture_test.dart` checks many of
  them.
- A test for new logic and for every bug fixed.
- UI that works in light and dark, in Arabic and English.
- Every new string in both arb files in `assets/l10n/`.
- A source for any religious text.

Words with a fixed meaning in this project are in [GLOSSARY.md](GLOSSARY.md).

## Conduct

Everyone here follows the [Code of Conduct](CODE_OF_CONDUCT.md).
