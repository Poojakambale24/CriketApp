<<<<<<< HEAD
# CriketApp
=======
# CricketLoginApp

A Flutter app that implements a phone number login with OTP and a multi-step profile creation flow that matches the provided mockups. Uses Roboto, primary orange `#FF6A00`, and white app bars.

## Features
- Phone authentication (Firebase Phone Auth)
- OTP screen with 6-digit inputs, countdown + resend
- Profile creation (personal details, player type, handedness), avatar upload to Firebase Storage
- Profile saved to Firestore and cached locally (SharedPreferences)
- Bottom navigation on profile pages and a simple Home screen

## Project structure (key files)
- `lib/main.dart` – app theme, routes, Firebase init
- `lib/providers/auth_provider.dart` – app state + phone login
- `lib/services/` – wrappers for Auth, Firestore, Storage
- `lib/screens/` – all screens for login/otp/profile/home
- `lib/widgets/` – `PrimaryButton`, `OtpInput`, etc.

## Dependencies (pubspec.yaml)
```
firebase_core
firebase_auth
cloud_firestore
firebase_storage
image_picker
shared_preferences
provider
cupertino_icons
```

## Firebase setup
1. Create Firebase project: `newcriketapp`.
2. Enable Phone Authentication in `Authentication > Sign-in method`.
3. Register your Android app (example package: `com.example.cricketloginapp`).
   - Download `google-services.json` and place at `android/app/google-services.json`.
   - Add SHA-1 for phone auth (Windows PowerShell):
     ```bash
     keytool -list -v -alias androiddebugkey -keystore %USERPROFILE%\.android\debug.keystore -storepass android -keypass android
     ```
4. Optionally register iOS and Web. For Web, reCAPTCHA is handled by Firebase automatically.
5. Recommended: use FlutterFire CLI to generate `firebase_options.dart` automatically:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This will replace `lib/firebase_options.dart`. You can also keep the provided keys in this repo (from the prompt) for quick start.
6. Test numbers: In Firebase Console > Authentication > Sign-in method > Phone, add testing phone numbers with static verification codes for local testing (no real SMS needed).

## Run
```bash
flutter pub get
flutter run -d chrome   # web, uses reCAPTCHA
# or
flutter run -d <device_id>
```

## Notes
- Update Firestore and Storage security rules appropriately for production. For quick testing:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /avatars/{file} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## Where to paste config files
- Android: `android/app/google-services.json`
- iOS: `ios/Runner/GoogleService-Info.plist`
- Web: `web/index.html` will be handled by FlutterFire; ensure `firebase_options.dart` exists in `lib/`.

## Testing the flow
- Launch the app; if signed out you see the login screen.
- Enter `+91` and a 10-digit number. On Next, OTP is requested.
- On OTP screen, either enter the test code from Firebase Console or wait for auto-read if supported.
- After verification, complete the profile steps and tap Save. Your profile is created at `users/{uid}` in Firestore, and avatar is uploaded to Storage.
>>>>>>> 799dffa (First commit - Cricket App)
