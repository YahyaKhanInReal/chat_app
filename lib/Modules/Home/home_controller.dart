import 'dart:async';
import 'package:chat_app/App/routes/app_routes.dart';
import 'package:chat_app/data/Services/auth_service.dart';
import 'package:chat_app/data/Services/local_db_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/user_model.dart';

import '../chat/chat_controller.dart';

class HomeController extends GetxController with WidgetsBindingObserver{

  final tabIndex = 0.obs;
  int get totalUnread {
    if (Get.isRegistered<ChatController>()) {
      return Get.find<ChatController>().totalUnread;
    }
    return 0;
  }

  final userProfile = Rxn<UserModel>();
  String userID = '';
  StreamSubscription? profileListener;

  @override
  void onInit(){
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      userID = currentUser.uid;
      loadProfile();
      setOnline(true);
    }
    WidgetsBinding.instance.addObserver(this);
    super.onInit();
  }

  Future<void> loadProfile()async{
    userProfile.value = await LocalDbService.getUser();
    if (userID.isEmpty) return;
    profileListener = FirebaseFirestore.instance
        .collection('users')
        .doc(userID)
        .snapshots()
        .listen((doc){
      if(doc.exists && doc.data() != null){
        userProfile.value = UserModel.fromMap(doc.data()!);
      }
    }, onError: (error) {
      debugPrint('Firestore profile listener error: $error');
    });
  }

  void setOnline(bool online){
    if (userID.isEmpty) return;
    FirebaseFirestore.instance.collection('users').doc(userID).update({
      'isOnline' : online,
      'lastSeen' : DateTime.now().millisecondsSinceEpoch
    }).catchError((error) {
      debugPrint('Firestore setOnline error: $error');
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state){
    if(state == AppLifecycleState.resumed){
      setOnline(true);
    }else if(state == AppLifecycleState.paused){
      setOnline(false);
    }

    super.didChangeAppLifecycleState(state);
  }


  void confirmLogOut(){
    Get.defaultDialog(
      title: "Logout",
      middleText: "Are you sure you want to logout?",
      textConfirm: "Logout",
      textCancel: "Cancel",
      onConfirm: ()async{
        Get.back();
        await AuthService().logout();
        Get.offAllNamed(AppRoutes.login);
      }
    );
  }



  // Tab Change Logic
  void changeTab(int index) {
    tabIndex.value = index;
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    profileListener?.cancel();
    super.onClose();
  }
}



// UserModel? profile;
// RxString name = ''.obs;
// RxString email = ''.obs;
// RxString uid = ''.obs;
//
// @override
// void onInit() {
//   super.onInit();
//   loadProfile();
// }

// SQLite se user lao aur uska sara data print karo
// Future<void> loadProfile() async {
//   profile = await LocalDbService.getUser();
//   if (profile == null) {
//     print('No user found in local DB');
//     name.value = 'profile';
//     email.value = 'demo@chatnest.com';
//     uid.value = 'demo-user-id-123';
//     return;
//   }
//   uid.value=profile!.uid;
//   print('uid: ${profile!.uid}');
//   name.value=profile!.name;
//   print('name: ${profile!.name}');
//   email.value=profile!.email;
//   print('email: ${profile!.email}');
//   print('isOnline: ${profile!.isOnline}');
//   print('createdAt: ${profile!.createdAt}');
//   print('lastSeen: ${profile!.lastSeen}');
//   print('initial: ${profile!.initial}');
// }