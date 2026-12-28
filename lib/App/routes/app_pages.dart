import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/Modules/Auth/Login/login_screen.dart';
import 'package:chat_app/Modules/Auth/Sign%20Up/sign_up.dart';
import 'package:chat_app/Modules/Home/home_controller.dart';
import 'package:chat_app/Modules/Home/home_screen.dart';
import 'package:chat_app/Modules/Notifications/notifications_screen.dart';
import 'package:chat_app/Modules/Splash/splash_screen.dart';
import 'package:chat_app/Modules/chat/chat_screen.dart';
import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:get/get.dart';

import '../../Modules/Splash/splash_controller.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => LoginScreen()),

    GetPage(name: AppRoutes.signUp, page: () => SignUpScreen()),

    GetPage(name: AppRoutes.chatScreen, page: () => ChatScreen()),

    GetPage(name: AppRoutes.home,
        page: () => HomeScreen(),
        binding: BindingsBuilder(() => Get.lazyPut(() => HomeController())) 
    ),

    GetPage(name: AppRoutes.chatDetail, page: () => const ChatDetailScreen()),

    GetPage(
      name: AppRoutes.notificationsScreen,
      page: () => NotificationsScreen(),
    ),

    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashView(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
  ];
}
