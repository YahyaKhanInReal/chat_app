
import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';

/// Pick a user to start a new chat (static demo data)
class NewChatScreen extends StatelessWidget {
  const NewChatScreen({super.key});

  // static: dummy users instead of ChatController.filteredUsers
  static const List<Map<String, dynamic>> dummyUsers = [
    {'name': 'Ali Khan', 'status': 'online', 'online': true},
    {'name': 'Ayesha Malik', 'status': 'last seen today at 1:15 PM', 'online': false},
    {'name': 'Hamza Raza', 'status': 'online', 'online': true},
    {'name': 'Sara Ahmed', 'status': 'last seen yesterday at 9:30 PM', 'online': false},
    {'name': 'Usman Tariq', 'status': 'last seen 25 min ago', 'online': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New chat')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name or email',
                prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: dummyUsers.length,
              itemBuilder: (context, i) {
                final user = dummyUsers[i];
                final String name = user['name'];
                final bool online = user['online'];
                return ListTile(
                  leading: UserAvatar(initial: name[0], isOnline: online),
                  title: Text(name,
                      style: AppTextStyles.title.copyWith(fontSize: 16)),
                  subtitle: Text(
                    user['status'],
                    style: AppTextStyles.caption.copyWith(
                      color: online ? AppColors.onlineColor : AppColors.textSecondary,
                    ),
                  ),
                  onTap: () => Get.off(() => ChatDetailScreen(name: name)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}