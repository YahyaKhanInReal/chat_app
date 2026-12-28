import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../App/routes/app_routes.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import '../../data/Services/auth_service.dart';
import 'home_controller.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Obx(() {
        final userProfile = controller.userProfile.value;

        if (userProfile == null) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(
              child: UserAvatar(initial: 'D', radius: 44, isOnline: true),
            ),
            const SizedBox(height: 16),

            Center(child: Text(userProfile.name, style: AppTextStyles.heading)),

            const SizedBox(height: 4),

            Center(
              child: Text(userProfile.email, style: AppTextStyles.caption),
            ),

            const SizedBox(height: 32),
            Card(
              elevation: 0,
              color: AppColors.surfaceColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.borderColor),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.badge_outlined),
                    title: Text('User ID'),
                    subtitle: Text(
                      userProfile.uid,
                      style: AppTextStyles.caption,
                    ),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: AppColors.errorColor,
                    ),
                    title: const Text(
                      'Log out',
                      style: TextStyle(color: AppColors.errorColor),
                    ),
                    // Firebase se logout, phir Login screen
                    onTap: () async {
                      await AuthService().logout();
                      Get.offAllNamed(AppRoutes.login);
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
