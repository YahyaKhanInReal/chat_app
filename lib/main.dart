import 'package:chat_app/App/Theme/app_theme.dart';
import 'package:chat_app/App/routes/app_pages.dart';
import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:chat_app/data/Services/notification_service.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  LocalNotificationService.showNotificationFromRemoteMessage(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await LocalNotificationService.initialize();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  try {
    final fcmToken = await FirebaseMessaging.instance.getToken();
    debugPrint("==================================================");
    debugPrint("FCM Registration Token:\n$fcmToken");
    debugPrint("==================================================");
  } catch (e) {
    debugPrint("Error initializing FCM: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat App',
      theme: AppTheme.light,
      initialRoute: AppRoutes.splashScreen,
      getPages: AppPages.pages,
    );
  }
}


