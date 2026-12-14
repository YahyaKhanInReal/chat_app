import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_text_styles.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';

/// Unread messages (static demo data)
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  // static: dummy unread chats instead of NotificationsController.unreadChats
  static const List<Map<String, dynamic>> dummyUnread = [
    {'name': 'Ali Khan', 'count': 2, 'message': 'See you tomorrow!', 'time': '3:45 PM', 'online': true},
    {'name': 'Hamza Raza', 'count': 1, 'message': 'Did you push the code?', 'time': '11:02 AM', 'online': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        itemCount: dummyUnread.length,
        separatorBuilder: (_, __) => const Divider(height: 0, indent: 80),
        itemBuilder: (context, i) {
          final item = dummyUnread[i];
          final String name = item['name'];
          final int count = item['count'];
          return ListTile(
            leading: UserAvatar(initial: name[0], isOnline: item['online']),
            title: Text(
              '$count new message${count > 1 ? 's' : ''} from $name',
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(item['message'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption),
            trailing: Text(item['time'], style: AppTextStyles.caption),
            onTap: () => Get.to(() => ChatDetailScreen(name: name)),
          );
        },
      ),
    );
  }
}