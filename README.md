# Waka

## Getting Started

1. Install Flutter and dependencies.
2. Run `flutter pub get`.
3. Run the app with `flutter run`.

## Secrets Setup

- Copy `.secrets/app_secrets.dart` to `lib/utils/constants/app_secrets.dart` if it is missing.
- Copy `.secrets/google-services.json` to `android/app/google-services.json` if it is missing.

## Web Firebase Setup

Firebase on web needs explicit Firebase Web App values.

Run web with:

```bash
flutter run -d chrome \
  --dart-define=FIREBASE_WEB_API_KEY=YOUR_WEB_API_KEY \
  --dart-define=FIREBASE_WEB_APP_ID=YOUR_WEB_APP_ID \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=626802069508 \
  --dart-define=FIREBASE_PROJECT_ID=waka-map-15f53
```

Optional defines:

- `FIREBASE_AUTH_DOMAIN` (default: `waka-map-15f53.firebaseapp.com`)
- `FIREBASE_STORAGE_BUCKET` (default: `waka-map-15f53.firebasestorage.app`)
- `FIREBASE_WEB_MEASUREMENT_ID`
