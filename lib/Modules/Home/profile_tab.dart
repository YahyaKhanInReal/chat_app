import 'package:chat_app/Modules/Auth/Login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  // static: dummy profile instead of HomeController.profile
  static const String name = 'Demo User';
  static const String email = 'demo@chatnest.com';
  static const String uid = 'demo-user-id-123';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Center(
            child: UserAvatar(initial: 'D', radius: 44, isOnline: true),
          ),
          const SizedBox(height: 16),
          const Center(child: Text(name, style: AppTextStyles.heading)),
          const SizedBox(height: 4),
          const Center(child: Text(email, style: AppTextStyles.caption)),
          const SizedBox(height: 32),
          Card(
            elevation: 0,
            color: AppColors.surfaceColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side:  BorderSide(color: AppColors.borderColor),
            ),
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.badge_outlined),
                  title: Text('User ID'),
                  subtitle: Text(uid, style: AppTextStyles.caption),
                ),
                const Divider(height: 0),
                ListTile(
                  leading:  Icon(Icons.logout, color: AppColors.errorColor),
                  title:  Text('Log out',
                      style: TextStyle(color: AppColors.errorColor)),
                  // static: go back to Login
                  onTap: () => Get.offAll(() => LoginScreen()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}