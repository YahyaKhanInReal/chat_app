import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDSxHn80EWgj83YV14UE7r1y493NIP_MZk',
    appId: '1:714308350651:web:b599acdef4e1ded9436f9e',
    messagingSenderId: '714308350651',
    projectId: 'chat-app-4fb76',
    authDomain: 'chat-app-4fb76.firebaseapp.com',
    storageBucket: 'chat-app-4fb76.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVZNR6FYfypqt4HL4LC2zAtpTjp5CUWI4',
    appId: '1:714308350651:android:ad5fc686b6174814436f9e',
    messagingSenderId: '714308350651',
    projectId: 'chat-app-4fb76',
    storageBucket: 'chat-app-4fb76.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBWTAHad2VhtM2qUoKMDwKEPUcZqRCiGKw',
    appId: '1:714308350651:ios:c1629d6edebc69ba436f9e',
    messagingSenderId: '714308350651',
    projectId: 'chat-app-4fb76',
    storageBucket: 'chat-app-4fb76.firebasestorage.app',
    iosBundleId: 'com.example.chatApp',
  );
}
