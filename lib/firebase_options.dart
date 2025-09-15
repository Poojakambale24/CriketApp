import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return ios;
      case TargetPlatform.windows:
        return android;
      case TargetPlatform.linux:
        return android;
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBR56Za2uZkxsd8JJ1VK_hWISd7ZlH-UIM',
    appId: '1:669323150403:web:09b0016813425174ffc0f6',
    messagingSenderId: '669323150403',
    projectId: 'newcriketapp',
    authDomain: 'newcriketapp.firebaseapp.com',
    storageBucket: 'newcriketapp.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBR56Za2uZkxsd8JJ1VK_hWISd7ZlH-UIM',
    appId: '1:669323150403:web:09b0016813425174ffc0f6',
    messagingSenderId: '669323150403',
    projectId: 'newcriketapp',
    storageBucket: 'newcriketapp.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBR56Za2uZkxsd8JJ1VK_hWISd7ZlH-UIM',
    appId: '1:669323150403:web:09b0016813425174ffc0f6',
    messagingSenderId: '669323150403',
    projectId: 'newcriketapp',
    storageBucket: 'newcriketapp.appspot.com',
    iosBundleId: 'com.example.cricketloginapp',
  );
}
