import 'package:get/get.dart';
import '../../App/routes/app_routes.dart';
import '../../data/Services/auth_service.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(seconds: 2));

    final loggedIn = await AuthService().isLoggedIn();
    Get.offAllNamed(loggedIn ? AppRoutes.home : AppRoutes.login);
  }
}