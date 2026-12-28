import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/message_model.dart';
import '../../data/models/user_model.dart';

class ChatDetailController extends GetxController {
  final UserModel? userParam;
  ChatDetailController({this.userParam});

  String myId = '';
  String chatId = '';
  late Rx<UserModel> otherUser;

  final messages = <MessageModel>[].obs;
  final isLoading = true.obs;
  final otherTyping = false.obs;
  final hasText = false.obs;

  final msgCtrl = TextEditingController();
  bool iAmTyping = false;
  Timer? _typingTimer;

  // Listeners
  StreamSubscription? messageListener;
  StreamSubscription? typingListener;
  StreamSubscription? userListner;

  @override
  void onInit() {
    super.onInit();
    myId = FirebaseAuth.instance.currentUser?.uid ?? '';

    final UserModel? argsUser = userParam ?? (Get.arguments is UserModel ? Get.arguments as UserModel : null);

    if (argsUser != null) {
      otherUser = argsUser.obs;
    } else {
      otherUser = UserModel(
        uid: '',
        name: 'Chat',
        email: '',
        isOnline: false,
        createdAt: DateTime.now(),
        lastSeen: DateTime.now(),
      ).obs;
    }

    if (myId.isNotEmpty && otherUser.value.uid.isNotEmpty) {
      chatId = makeChatId(myId, otherUser.value.uid);
      listenToMessages();
      listenToTyping();
      listenToOtherUser();
    } else {
      isLoading.value = false;
    }
  }

  String makeChatId(String a, String b) {
    if (a.compareTo(b) < 0) return '${a}_$b';
    return '${b}_$a';
  }

  void listenToMessages() {
    if (chatId.isEmpty) return;
    messageListener = FirebaseDatabase.instance
        .ref('chats/$chatId/messages')
        .onValue
        .listen((event) {
      final list = <MessageModel>[];
      final data = event.snapshot.value;
      if (data is Map) {
        data.forEach((messageId, value) {
          if (value is Map) {
            list.add(MessageModel.fromMap(messageId.toString(), value));
          }
        });
      }
      list.sort((a, b) => b.time.compareTo(a.time));
      messages.value = list;

      isLoading.value = false;
      markAsSeen();
    }, onError: (error) {
      debugPrint('Firebase Database listenToMessages error: $error');
      isLoading.value = false;
    });
  }

  void listenToTyping() {
    if (chatId.isEmpty || myId.isEmpty) return;
    typingListener = FirebaseDatabase.instance
        .ref('userChats/$myId/$chatId/typing')
        .onValue
        .listen((event) {
      final val = event.snapshot.value;
      if (val is bool) {
        otherTyping.value = val;
      } else {
        otherTyping.value = false;
      }
    }, onError: (error) {
      debugPrint('Error listening to typing status: $error');
    });
  }

  void listenToOtherUser() {
    final otherId = otherUser.value.uid;
    if (otherId.isEmpty) return;
    userListner = FirebaseFirestore.instance
        .collection('users')
        .doc(otherId)
        .snapshots()
        .listen((doc) {
      if (doc.exists && doc.data() != null) {
        otherUser.value = UserModel.fromMap(doc.data()!);
      }
    }, onError: (error) {
      debugPrint('Error listening to other user profile: $error');
    });
  }

  void onTextChanged(String text) {
    hasText.value = text.trim().isNotEmpty;
    if (chatId.isEmpty || otherUser.value.uid.isEmpty) return;

    if (text.trim().isNotEmpty) {
      if (!iAmTyping) {
        iAmTyping = true;
        _setTypingStatus(true);
      }
      _typingTimer?.cancel();
      _typingTimer = Timer(const Duration(seconds: 2), () {
        if (iAmTyping) {
          iAmTyping = false;
          _setTypingStatus(false);
        }
      });
    } else {
      _typingTimer?.cancel();
      if (iAmTyping) {
        iAmTyping = false;
        _setTypingStatus(false);
      }
    }
  }

  void _setTypingStatus(bool typing) {
    final otherId = otherUser.value.uid;
    if (otherId.isEmpty || chatId.isEmpty) return;
    FirebaseDatabase.instance
        .ref('userChats/$otherId/$chatId/typing')
        .set(typing)
        .catchError((e) {
      debugPrint('Error updating typing status: $e');
    });
  }

  void markAsSeen() {
    if (chatId.isEmpty || myId.isEmpty) return;
    final updates = <String, dynamic>{};
    for (final msg in messages) {
      if (msg.senderId != myId && !msg.seen) {
        updates['chats/$chatId/messages/${msg.id}/seen'] = true;
      }
    }

    updates['userChats/$myId/$chatId/unread'] = 0;
    updates['userChats/$myId/$chatId/seen'] = true;
    if (otherUser.value.uid.isNotEmpty) {
      updates['userChats/${otherUser.value.uid}/$chatId/seen'] = true;
    }

    FirebaseDatabase.instance.ref().update(updates).catchError((error) {
      debugPrint('Error marking as seen: $error');
    });
  }

  Future<void> send() async {
    final text = msgCtrl.text.trim();
    if (text.isEmpty || myId.isEmpty || otherUser.value.uid.isEmpty) return;

    _typingTimer?.cancel();
    if (iAmTyping) {
      iAmTyping = false;
      _setTypingStatus(false);
    }

    msgCtrl.clear();
    hasText.value = false;

    final otherId = otherUser.value.uid;
    final db = FirebaseDatabase.instance.ref();
    final messageId = db.child('chats/$chatId/messages').push().key;
    if (messageId == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;

    final notifId = db.child('notifications/$otherId').push().key;

    final updates = <String, dynamic>{
      'chats/$chatId/messages/$messageId': {
        'senderId': myId,
        'text': text,
        'time': now,
        'seen': false,
        'deleted': false,
      },

      // Sender chat row
      'userChats/$myId/$chatId/otherId': otherId,
      'userChats/$myId/$chatId/lastMessage': text,
      'userChats/$myId/$chatId/lastSenderId': myId,
      'userChats/$myId/$chatId/time': now,
      'userChats/$myId/$chatId/unread': 0,
      'userChats/$myId/$chatId/seen': false,

      // Recipient chat row
      'userChats/$otherId/$chatId/otherId': myId,
      'userChats/$otherId/$chatId/lastMessage': text,
      'userChats/$otherId/$chatId/lastSenderId': myId,
      'userChats/$otherId/$chatId/time': now,
      'userChats/$otherId/$chatId/unread': ServerValue.increment(1),
      'userChats/$otherId/$chatId/typing': false,
      'userChats/$otherId/$chatId/seen': false,
    };

    if (notifId != null) {
      final myName = FirebaseAuth.instance.currentUser?.displayName ?? 'Someone';
      updates['notifications/$otherId/$notifId'] = {
        'senderId': myId,
        'receiverId': otherId,
        'text': '$myName: $text',
        'time': now,
        'read': false,
      };
    }

    try {
      await db.update(updates);
    } catch (e) {
      debugPrint('Error sending message: $e');
      Get.snackbar('Error', 'Failed to send message: $e');
    }
  }

  @override
  void onClose() {
    _typingTimer?.cancel();
    if (iAmTyping) {
      _setTypingStatus(false);
    }
    messageListener?.cancel();
    typingListener?.cancel();
    userListner?.cancel();
    msgCtrl.dispose();
    super.onClose();
  }
}