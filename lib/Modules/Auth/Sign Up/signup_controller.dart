import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/Modules/Auth/Login/login_screen.dart';
import 'package:chat_app/Modules/chat/chat_screen.dart';
import 'package:chat_app/data/Services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isHiddenPassword = true.obs;
  final isHiddenCPassword = true.obs;
  final isLoading = false.obs;

  ///Hide Password
  void togglePassword() {
    isHiddenPassword.value = !isHiddenPassword.value;
  }

  ///Hide Confirm Password
  void toggleCPassword() {
    isHiddenCPassword.value = !isHiddenCPassword.value;
  }

  ///Validate Name
  String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Please Enter your name';
    }
    return null;
  }

  ///Validate Email
  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) return 'Email cannot be empty';
    if (!GetUtils.isEmail(email)) {
      return "Please Enter a valid email";
    }
    return null;
  }

  ///Validate Password
  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return "Password is required";
    }
    if (password.length < 8) {
      return "The password must contain atleast 8 characters";
    }
    return null;
  }

  ///validate Confirm Password
  String? validateConfirmPassword(String? cPassword){
    if(cPassword == null || cPassword.isEmpty) return "Confirm Password is required";
    if(cPassword != passwordController.text){
      return "Password does not match ";
    }
    return null;
  }

  Future<void> signUp()async{
    if(!signUpFormKey.currentState!.validate()) return;
    isLoading.value = true;

    try{
      await AuthService().signUp(
          fullName: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text.trim()
      );

      Get.snackbar("Successful", "Account created!");

      Get.offAllNamed(AppRoutes.login);


    }catch(e){
      Get.snackbar("Error", e.toString());

    }finally{
      isLoading.value = false;
    }

  }

  // @override
  // void onClose() {
  //   nameController.dispose();
  //   emailController.dispose();
  //   passwordController.dispose();
  //   confirmPasswordController.dispose();
  //   super.onClose();
  // }

}
