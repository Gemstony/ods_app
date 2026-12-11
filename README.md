# ods_app

A new Flutter project.

## Localization

ODS starts in Kiswahili (`sw`) on a new installation. Select **Lugha**
on the sign-in screen or in any role's profile to switch to English (`en`).
The choice is stored on the device and does not change the user's account.

Add frontend messages to `lib/l10n/app_en.arb` and `lib/l10n/app_sw.arb`,
using the same key in both. Use named placeholders for dynamic values and
ICU plurals for counts. Run `flutter gen-l10n` from this directory to refresh
the generated Dart files, then use `context.l10n` in widgets. Keep API values,
identifiers and user-entered text separate from translated display labels.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
