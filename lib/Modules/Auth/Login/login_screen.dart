import 'package:chat_app/App/Theme/app_colors.dart';
import 'package:chat_app/App/Theme/app_text_styles.dart';
import 'package:chat_app/App/routes/app_pages.dart';
import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/Modules/Auth/Login/login_controller.dart';
import 'package:chat_app/Modules/Auth/Sign%20Up/sign_up.dart';
import 'package:chat_app/Widgets/Custom_Widgets/custom_button.dart';
import 'package:chat_app/Widgets/Custom_Widgets/custom_input_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: controller.formKeyLogin,
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .center,
              children: [
                SizedBox(height: 70,),
                Icon(
                  Icons.chat_bubble,
                  color: AppColors.primaryColor,
                  size: 60,
                ),
                SizedBox(height: 20),

                ///Main Heading Text
                Text("Welcome Back", style: AppTextStyles.heading),
                SizedBox(height: 5),
                Text(
                  "Login to continue chatting",
                  style: AppTextStyles.caption,
                ),
                SizedBox(height: 30),

                ///TextFormFields
                CustomInputField(
                  controller: controller.emailControllerLogin,
                  validator: controller.validateEmail,
                  hintText: "Enter your email",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                SizedBox(height: 10),
                Obx(() {
                  return CustomInputField(
                    controller: controller.passwordControllerLogin,
                    validator: controller.validatePassword,
                    obscureText: controller.isHiddenPassword.value,
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: controller.togglePassword,
                      icon: Icon(
                        controller.isHiddenPassword.value == true
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                      ),
                    ),
                    hintText: "Enter your password",
                  );
                }),
                SizedBox(height: 10),
                Align(
                  alignment: .centerEnd,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot password?",
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Obx(
                  () => CustomButton(
                    buttonLabel: "Login",
                    isLoading: controller.isLoading.value,
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.login(),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Don't have an account?", style: AppTextStyles.body),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.signUp);
                      },
                      child: Text("Sign up", style: AppTextStyles.button),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
