import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../App/utils/helper.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import 'chat_controller.dart';

/// Pick a user to start a new chat (static demo data)
class NewChatScreen extends StatelessWidget {
  const NewChatScreen({super.key});

  // static: dummy users instead of ChatController.filteredUsers


  @override
  Widget build(BuildContext context) {
    final controller =Get.find<ChatController>();
    return Scaffold(
      appBar: AppBar(title: const Text('New chat')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (val) => controller.search.value = val,
              decoration: const InputDecoration(
                hintText: 'Search by name or email',
                prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () {
                final userList = controller.filteredUsers;
                if (userList.isEmpty) {
                  return const Center(
                    child: Text('No users found', style: AppTextStyles.caption),
                  );
                }
                return ListView.builder(
                  itemCount: userList.length,
                  itemBuilder: (context, i) {
                    final user = userList[i];
                    final bool online = user.isOnline;
                    return ListTile(
                      leading: UserAvatar(initial: user.initial, isOnline: online),
                      title: Text(user.name,
                          style: AppTextStyles.title.copyWith(fontSize: 16)),
                      subtitle: Text(
                        online ? 'online' : formatLastSeen(user.lastSeen),
                        style: AppTextStyles.caption.copyWith(
                          color: online ? AppColors.onlineColor : AppColors.textSecondary,
                        ),
                      ),
                      onTap: () => Get.off(() => ChatDetailScreen(user: user), arguments: user),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}