import 'package:chat_app/App/Theme/app_text_styles.dart';
import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/Modules/Auth/Sign%20Up/signup_controller.dart';
import 'package:chat_app/Widgets/Custom_Widgets/custom_button.dart';
import 'package:chat_app/Widgets/Custom_Widgets/custom_input_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignupController signUpController = Get.put(SignupController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: signUpController.signUpFormKey,
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .center,
              children: [

                SizedBox(height: 100,),
                ///Main Heading Text
                Text("Create account", style: AppTextStyles.heading),
                SizedBox(height: 5),
                Text(
                  "Join chat app in less then a minute",
                  style: AppTextStyles.caption,
                ),
                SizedBox(height: 30),

                ///TextFormFields
                CustomInputField(
                  controller: signUpController.nameController,
                  validator: signUpController.validateName,
                    hintText: "Enter full name",
                  prefixIcon: Icon(Icons.drive_file_rename_outline),
                ),
                SizedBox(height: 10),
                CustomInputField(
                  controller: signUpController.emailController,
                  validator: signUpController.validateEmail,
                  hintText: "Enter your email",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                SizedBox(height: 10),
                 Obx(() {
                   return  CustomInputField(
                     controller: signUpController.passwordController,
                     validator: signUpController.validatePassword,
                     obscureText: signUpController.isHiddenPassword.value,
                     prefixIcon: Icon(Icons.lock_outline),
                     suffixIcon: IconButton(
                     onPressed: signUpController.togglePassword,
                     icon: Icon(
                       signUpController.isHiddenPassword.value == true
                           ? Icons.visibility_off_outlined
                           : Icons.visibility,
                     ),
                     ),
                     hintText: "Enter your password",
                   );
                 }),
                SizedBox(height: 10,),
                Obx((){
                  return CustomInputField(
                    controller: signUpController.confirmPasswordController,
                    obscureText: signUpController.isHiddenCPassword.value,
                    hintText: "Confirm password",
                    validator: signUpController.validateConfirmPassword,
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: signUpController.toggleCPassword,
                      icon: Icon(
                        signUpController.isHiddenCPassword.value == true
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                      ),
                    ),
                  );
                }),

                SizedBox(height: 10),
                Obx(()=>
                  CustomButton(
                    buttonLabel: "Sign up",
                    isLoading: signUpController.isLoading.value,
                    onPressed: signUpController.isLoading.value
                        ? null
                        : () => signUpController.signUp(),
                  ),
                ),

                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Already have an account?", style: AppTextStyles.body),
                    TextButton(
                      // style: ButtonStyle(padding: .all(EdgeInsets.zero)),
                      onPressed: () {
                        Get.back();
                      },
                      child: Text("Login", style: AppTextStyles.button),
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
