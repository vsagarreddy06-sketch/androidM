# APP Minor (Flutter)

This workspace contains a minimal Flutter app with two screens:

- Simple Calculator (basic arithmetic and modulo)
- Registration Form (stores user data into Firebase Realtime Database)

Setup & Run

1. Install Flutter SDK and ensure `flutter` is on your PATH.
2. From this folder run:

```bash
flutter pub get
flutter run
```

Firebase

This sample uses `firebase_core` and `firebase_database`. To make the registration form work you must configure Firebase for Android/iOS:

- Create a Firebase project in the Firebase Console.
- Add an Android app and download `google-services.json`, then place it under `android/app/`.
- (iOS) Add an iOS app and download `GoogleService-Info.plist` and add to Xcode project.
- Follow FlutterFire docs: https://firebase.flutter.dev/docs/overview

Notes

- The calculator implements simple chained/binary operations suitable for demonstration.
- The registration form writes to `/users` in the Realtime Database via `push()`.
