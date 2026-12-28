import 'package:chat_app/Modules/Splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.white,
              child: Icon(Icons.chat_bubble_rounded,
                  size: 46, color: AppColors.primaryColor),
            ),
            SizedBox(height: 20),
            Text('ChatApp',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            SizedBox(height: 6),
            Text('Chat in realtime',
                style: TextStyle(color: Colors.white70)),
            SizedBox(height: 40),
            CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(Colors.orange),
                color: Colors.white),
          ],
        ),
      ),
    );
  }
}