import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import 'new_chat_screen.dart';

/// Chats tab (static demo data)
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  // static: dummy chats instead of ChatController.visibleChats
  static const List<Map<String, dynamic>> dummyChats = [
    {'name': 'Ali Khan', 'message': 'See you tomorrow!', 'time': '3:45 PM', 'unread': 2, 'online': true},
    {'name': 'Ayesha Malik', 'message': 'You: Thanks for the notes', 'time': '1:10 PM', 'unread': 0, 'online': false},
    {'name': 'Hamza Raza', 'message': 'typing...', 'time': '11:02 AM', 'unread': 1, 'online': true},
    {'name': 'Sara Ahmed', 'message': 'Okay, done 👍', 'time': 'Yesterday', 'unread': 0, 'online': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      body: ListView.separated(
        itemCount: dummyChats.length,
        separatorBuilder: (_, __) => const Divider(height: 0, indent: 80),
        itemBuilder: (context, i) {
          final chat = dummyChats[i];
          final String name = chat['name'];
          final int unread = chat['unread'];
          final bool isTyping = chat['message'] == 'typing...';
          return ListTile(
            onTap: () => Get.to(() => ChatDetailScreen(name: name)),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: UserAvatar(initial: name[0], isOnline: chat['online']),
            title: Text(name, style: AppTextStyles.title.copyWith(fontSize: 16)),
            subtitle: Text(
              chat['message'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isTyping ? AppColors.secondaryColor : AppColors.textSecondary,
                fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['time'],
                  style: AppTextStyles.caption.copyWith(
                    color: unread > 0 ? AppColors.primaryColor : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                if (unread > 0)
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('$unread',
                        style:
                        const TextStyle(color: Colors.white, fontSize: 12)),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.surfaceColor,
        onPressed: () => Get.to(() => const NewChatScreen()),
        child: const Icon(Icons.edit_outlined),
      ),
    );
  }
}