import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/data/Services/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final formKeyLogin = GlobalKey<FormState>();
  final emailControllerLogin = TextEditingController();
  final passwordControllerLogin = TextEditingController();

  final isHiddenPassword = true.obs;
  final isLoading = false.obs;

  ///Toggle Password
  void togglePassword() {
    isHiddenPassword.value = !isHiddenPassword.value;
  }

  ///Validation of Email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email cannot be empty';
    if (!GetUtils.isEmail(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  ///Validation of Password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter the password";
    }
    return null;
  }

  ///Login Button
  Future<void> login() async {
    if (!formKeyLogin.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await AuthService().login(
        email: emailControllerLogin.text.trim(),
        password: passwordControllerLogin.text,
      );
      Get.offAllNamed(AppRoutes.home); // back dabane par login wapas na aaye
    } catch (e) {
      Get.snackbar('Login failed',e.toString() );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> forgotPassword() async {
    final email = emailControllerLogin.text.trim();
    if (!GetUtils.isEmail(email)) {
      Get.snackbar('Email', 'Pehle apna email likhein');
      return;
    }
    try {
      await AuthService().sendPasswordReset(email);
      Get.snackbar('Email sent', 'Password reset link email par bhej diya');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void goToSignup() => Get.toNamed(AppRoutes.signUp);
  //
  // @override
  // void onClose(){
  //   emailControllerLogin.dispose();
  //   passwordControllerLogin.dispose();
  //   super.dispose();
  // }

}
