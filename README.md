# Smart Quiz Flutter App

A starter Flutter app containing 50 Flutter & App Development MCQs.

## Run
```bash
flutter pub get
flutter run
```

## Included
- 50 Flutter and app-development MCQs
- 60-minute timer starts only after Start
- Answer or skip questions
- Manual Submit button; time expiry auto-submits
- Network connectivity check before starting
- Connection-loss partial result and retake option
- Back/app-background detection and cheating status
- Result summary and answer review

## Important limitations of this local demo
- Connectivity detection checks network interface status; it does not prove that the internet can reach a server.
- Local SharedPreferences are not tamper-proof. A student can clear app data or reinstall.
- Mobile operating systems may report lifecycle changes for reasons other than deliberate cheating.
- Strong anti-cheat enforcement, secure one-attempt policy, cross-device records, and reliable offline synchronization require a backend and server-side validation.
- Current demo saves only summary attempt fields locally. Add secure answer-by-answer server synchronization when backend is connected.
