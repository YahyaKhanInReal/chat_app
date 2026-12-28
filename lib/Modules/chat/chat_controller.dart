import 'dart:async';
import 'package:chat_app/Modules/chat/new_chat_screen.dart';
import 'package:chat_app/Modules/chatDetail/chat_detail_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../data/models/chat_model.dart';
import '../../data/models/user_model.dart';
import 'package:firebase_database/firebase_database.dart';

class ChatController extends GetxController {
  String myId = '';
  final chats = <ChatModel>[].obs;
  final users = <UserModel>[].obs;

  final search = ''.obs;
  final isLoading = true.obs;

  StreamSubscription? chatsListener;
  StreamSubscription? userListener;

  @override
  void onInit() {
    super.onInit();
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      myId = currentUser.uid;
      listenToChats();
      listenToUsers();
    } else {
      isLoading.value = false;
    }
  }

  List<UserModel> get filteredUsers {
    if (search.value.trim().isEmpty) return users;
    final query = search.value.trim().toLowerCase();
    return users.where((u) =>
      u.name.toLowerCase().contains(query) ||
      u.email.toLowerCase().contains(query)
    ).toList();
  }

  int get totalUnread {
    return chats.fold<int>(0, (total, chat) => total + chat.unread);
  }

  void listenToChats() {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      myId = currentUser.uid;
    }
    if (myId.isEmpty) {
      isLoading.value = false;
      return;
    }
    chatsListener = FirebaseDatabase.instance.ref('userChats/$myId').onValue.listen((event){
      final list = <ChatModel>[];
      final data = event.snapshot.value;
      if (data is Map){
        data.forEach((chatId, value){
          if (value is Map) {
            try {
              final chat = ChatModel.fromMap(chatId.toString(), value);
              if (chat.otherId.isNotEmpty) list.add(chat);
            } catch (e) {
              debugPrint('Error parsing ChatModel: $e');
            }
          }
        });
      }

      list.sort(((a, b) => b.time.compareTo(a.time)));
      chats.value = list;
      isLoading.value = false;
    }, onError: (error) {
      debugPrint('Firebase Database listenToChats error: $error');
      isLoading.value = false;
    });
  }

  void listenToUsers() {
    userListener = FirebaseFirestore.instance
        .collection('users')
        .snapshots()
        .listen((snapshot) {
      final list = <UserModel>[];
      for (final doc in snapshot.docs) {
        final user = UserModel.fromMap(doc.data());
        if (user.uid == myId) continue; // Skip current user
        list.add(user);
      }
      list.sort((a,b)=>a.name.compareTo(b.name));
      users.value=list;
    }, onError: (error) {
      debugPrint('Firestore listenToUsers error: $error');
    });
  }


  /// Start
  void startChat(UserModel user){
    Get.to(() => ChatDetailScreen(user: user), arguments: user);
  }
  void openChat(UserModel user){
    Get.to(() => ChatDetailScreen(user: user), arguments: user);
  }

  void goToNewChat(){
    search.value='';
    Get.to(()=>const NewChatScreen());
  }

  @override
  void onClose() {
    chatsListener?.cancel();
    userListener?.cancel();
    super.onClose();
  }
}