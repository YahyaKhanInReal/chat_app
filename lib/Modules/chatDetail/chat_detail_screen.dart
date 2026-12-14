import 'package:flutter/material.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';

/// Messages screen (static demo data)
class ChatDetailScreen extends StatelessWidget {
  // static: name is passed directly; the real version gets the user from Get.arguments
  final String name;
  const ChatDetailScreen({super.key, this.name = 'Ali Khan'});

  // static: dummy messages, newest first (list is reversed)
  static const List<Map<String, dynamic>> dummyMessages = [
    {'text': 'See you tomorrow!', 'isMe': false, 'time': '3:45 PM', 'seen': false},
    {'text': 'Great, I will bring the notes 📒', 'isMe': true, 'time': '3:44 PM', 'seen': true},
    {'text': 'Class is at 10 AM', 'isMe': false, 'time': '3:42 PM', 'seen': false},
    {'text': 'What time is the Flutter class?', 'isMe': true, 'time': '3:40 PM', 'seen': true},
    {'text': 'Hi! 👋', 'isMe': false, 'time': '3:39 PM', 'seen': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            UserAvatar(initial: name[0], isOnline: true, radius: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.title),
                  Text('online',
                      style: AppTextStyles.caption
                          .copyWith(color: AppColors.onlineColor)),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: dummyMessages.length,
              itemBuilder: (context, i) {
                final msg = dummyMessages[i];
                final bubble = _bubble(context, msg);
                // date chip above the oldest message
                if (i == dummyMessages.length - 1) {
                  return Column(children: [_dateChip('Today'), bubble]);
                }
                return bubble;
              },
            ),
          ),
          _input(),
        ],
      ),
    );
  }

  Widget _bubble(BuildContext context, Map<String, dynamic> msg) {
    final bool isMe = msg['isMe'];
    const radius = Radius.circular(16);
    final timeColor = isMe ? Colors.white70 : AppColors.textSecondary;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints:
        BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 12),
        padding: const EdgeInsets.fromLTRB(12, 8, 10, 6),
        decoration: BoxDecoration(
          color: isMe ? AppColors.primaryColor : AppColors.bubbleOtherColor,
          borderRadius: BorderRadius.only(
            topLeft: radius,
            topRight: radius,
            bottomLeft: isMe ? radius : Radius.zero,
            bottomRight: isMe ? Radius.zero : radius,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(msg['text'],
                style: TextStyle(
                    fontSize: 15,
                    color: isMe ? AppColors.surfaceColor : AppColors.textPrimary)),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(msg['time'], style: TextStyle(fontSize: 11, color: timeColor)),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    msg['seen'] ? Icons.done_all : Icons.done,
                    size: 16,
                    color: msg['seen'] ? AppColors.accentColor : Colors.white70,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateChip(String label) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Text(label,
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ),
    );
  }

  Widget _input() {
    return SafeArea(
      child: Container(
        color: AppColors.surfaceColor,
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        child: Row(
          children: [
            const Expanded(
              child: TextField(
                minLines: 1,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(hintText: 'Type a message'),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primaryColor,
              child: IconButton(
                icon: const Icon(Icons.send_rounded, color: Colors.white),
                onPressed: () {}, // static: does nothing yet
              ),
            ),
          ],
        ),
      ),
    );
  }
}