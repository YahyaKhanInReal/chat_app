import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../App/Theme/app_colors.dart';
import '../../App/Theme/app_text_styles.dart';
import '../../App/utils/helper.dart';
import '../../Widgets/Custom_Widgets/user_avatar.dart';
import '../../data/models/message_model.dart';
import '../../data/models/user_model.dart';
import 'chat_detail_controller.dart';

/// Messages screen. Open it with a UserModel in Get.arguments or user parameter.
class ChatDetailScreen extends StatelessWidget {
  final UserModel? user;
  final String? name;
  const ChatDetailScreen({super.key, this.user, this.name});

  @override
  Widget build(BuildContext context) {
    final UserModel? targetUser = user ?? (Get.arguments is UserModel ? Get.arguments as UserModel : null);
    Get.delete<ChatDetailController>(force: true);
    final controller = Get.put(ChatDetailController(userParam: targetUser));
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Obx(() {
          final user = controller.otherUser.value;
          final bool isTyping = controller.otherTyping.value;
          return Row(
            children: [
              UserAvatar(
                  initial: user.initial, isOnline: user.isOnline, radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: AppTextStyles.title),
                    Text(
                      isTyping
                          ? 'typing...'
                          : user.isOnline
                              ? 'online'
                              : formatLastSeen(user.lastSeen),
                      style: AppTextStyles.caption.copyWith(
                        color: isTyping
                            ? AppColors.secondaryColor
                            : user.isOnline
                                ? AppColors.onlineColor
                                : AppColors.textSecondary,
                        fontWeight: isTyping ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
      body: Column(
        children: [
          Expanded(child: _messages(controller)),
          _input(controller),
        ],
      ),
    );
  }

  Widget _messages(ChatDetailController controller) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      final list = controller.messages;
      if (list.isEmpty) {
        return Center(
          child: Text('Say hi to ${controller.otherUser.value.name} 👋',
              style: AppTextStyles.caption),
        );
      }
      return ListView.builder(
        reverse: true, // newest message (index 0) at the bottom
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: list.length,
        itemBuilder: (context, i) {
          final msg = list[i];
          // date chip above the first message of each day
          final showDate = i == list.length - 1 ||
              !isSameDay(msg.time, list[i + 1].time);
          return Column(
            children: [
              if (showDate) _dateChip(formatDayLabel(msg.time)),
              _bubble(context, msg, msg.senderId == controller.myId),
            ],
          );
        },
      );
    });
  }

  Widget _bubble(BuildContext context, MessageModel msg, bool isMe) {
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
            Text(msg.deleted ? 'This message was deleted' : msg.text,
                style: TextStyle(
                    fontSize: 15,
                    color: isMe ? AppColors.surfaceColor : AppColors.textPrimary)),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(formatTime(msg.time),
                    style: TextStyle(fontSize: 11, color: timeColor)),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    msg.seen ? Icons.done_all : Icons.done,
                    size: 16,
                    color: msg.seen ? AppColors.accentColor : Colors.white70,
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

  Widget _input(ChatDetailController controller) {
    return SafeArea(
      child: Container(
        color: AppColors.surfaceColor,
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.msgCtrl,
                onChanged: controller.onTextChanged,
                minLines: 1,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(hintText: 'Type a message'),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primaryColor,
              child: IconButton(
                icon: const Icon(Icons.send_rounded, color: Colors.white),
                onPressed: controller.send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
