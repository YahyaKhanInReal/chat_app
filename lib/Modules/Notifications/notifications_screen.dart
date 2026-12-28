import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../App/utils/helper.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import '../chat/chat_controller.dart';
import 'notification_controller.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationsController());
    final chatController = Get.isRegistered<ChatController>() ? Get.find<ChatController>() : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final list = controller.notifications;
        if (list.isEmpty) {
          return const Center(
            child: Text('No notifications yet', style: AppTextStyles.caption),
          );
        }
        return ListView.separated(
          itemCount: list.length,
          separatorBuilder: (_, _) => const Divider(height: 0, indent: 80),
          itemBuilder: (context, i) {
            final item = list[i];
            final senderUser = chatController?.users.firstWhereOrNull((u) => u.uid == item.senderId);
            final String initial = senderUser?.initial ?? (item.text.isNotEmpty ? item.text[0] : 'U');

            return ListTile(
              tileColor: item.read ? null : AppColors.primaryColor.withAlpha(13),
              leading: UserAvatar(initial: initial, isOnline: senderUser?.isOnline ?? false),
              title: Text(
                item.text,
                style: AppTextStyles.body.copyWith(
                  fontWeight: item.read ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
              subtitle: Text(
                formatChatTime(item.time),
                style: AppTextStyles.caption,
              ),
              trailing: item.read
                  ? null
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
              onTap: () {
                controller.markAsRead(item);
                if (senderUser != null) {
                  Get.to(() => ChatDetailScreen(user: senderUser), arguments: senderUser);
                }
              },
            );
          },
        );
      }),
    );
  }
}