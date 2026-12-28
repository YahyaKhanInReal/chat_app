import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../App/utils/helper.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import '../../data/models/user_model.dart';
import 'chat_controller.dart';

/// Chats tab
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChatController());

    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.chats.isEmpty) {
          return const Center(
            child: Text('No chats yet', style: AppTextStyles.caption),
          );
        }
        return ListView.separated(
          itemCount: controller.chats.length,
          separatorBuilder: (_, _) => const Divider(height: 0, indent: 80),
          itemBuilder: (context, i) {
            final chat = controller.chats[i];

            final user = controller.users
                .firstWhereOrNull((u) => u.uid == chat.otherId)
                ?? UserModel(
                  uid: chat.otherId,
                  name: 'User',
                  email: '',
                  isOnline: false,
                  createdAt: DateTime.now(),
                  lastSeen: DateTime.now(),
                );

            final int unread = chat.unread;
            final bool isTyping = chat.typing;
            final bool isMe = chat.lastSenderId == controller.myId;
            final String message = isTyping
                ? 'typing...'
                : isMe
                ? 'You: ${chat.lastMessage}'
                : chat.lastMessage;

            return ListTile(
              onTap: () => Get.to(() => ChatDetailScreen(user: user), arguments: user),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: UserAvatar(initial: user.initial, isOnline: user.isOnline),
              title: Text(user.name,
                  style: AppTextStyles.title.copyWith(fontSize: 16)),
              subtitle: Row(
                children: [
                  if (isMe) ...[
                    Icon(
                      chat.seen ? Icons.done_all : Icons.done,
                      size: 16,
                      color: chat.seen ? AppColors.accentColor : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Expanded(
                    child: Text(
                      message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                        isTyping ? AppColors.secondaryColor : AppColors.textSecondary,
                        fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatChatTime(chat.time),
                    style: AppTextStyles.caption.copyWith(
                      color: unread > 0
                          ? AppColors.primaryColor
                          : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (unread > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('$unread',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12)),
                    ),
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.surfaceColor,
        onPressed: controller.goToNewChat,
        child: const Icon(Icons.edit_outlined),
      ),
    );
  }
}