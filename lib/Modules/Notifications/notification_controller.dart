import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../data/Services/notification_service.dart';
import '../../data/models/notification_model.dart';

class NotificationsController extends GetxController {
  String myId = '';
  final notifications = <NotificationModel>[].obs;
  final isLoading = true.obs;
  bool _isFirstLoad = true;

  StreamSubscription? notificationsListner;

  @override
  void onInit() {
    super.onInit();
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      myId = currentUser.uid;
      listenToNotifications();
    } else {
      isLoading.value = false;
    }
  }

  int get unreadCount => notifications.where((n) => !n.read).length;

  void listenToNotifications() {
    if (myId.isEmpty) {
      isLoading.value = false;
      return;
    }
    notificationsListner = FirebaseDatabase.instance
        .ref('notifications/$myId')
        .limitToLast(50)
        .onValue
        .listen((event) {
      final list = <NotificationModel>[];
      final data = event.snapshot.value;
      if (data is Map) {
        data.forEach((id, value) {
          if (value is Map) {
            try {
              final item = NotificationModel.fromMap(id.toString(), value);
              if (item.senderId.isNotEmpty) list.add(item);
            } catch (e) {
              debugPrint('Error parsing notification: $e');
            }
          }
        });
      }
      list.sort((a, b) => b.time.compareTo(a.time));

      if (!_isFirstLoad && list.isNotEmpty) {
        final newest = list.first;
        if (!newest.read && (notifications.isEmpty || newest.id != notifications.first.id)) {
          LocalNotificationService.showLocalNotification(
            id: newest.id.hashCode,
            title: 'New Notification',
            body: newest.text,
          );
        }
      }
      _isFirstLoad = false;

      notifications.value = list;
      isLoading.value = false;
    }, onError: (error) {
      debugPrint('Error listening to notifications: $error');
      isLoading.value = false;
    });
  }

  void markAsRead(NotificationModel item) {
    if (myId.isEmpty || item.id.isEmpty) return;
    FirebaseDatabase.instance
        .ref('notifications/$myId/${item.id}/read')
        .set(true)
        .catchError((error) {
      debugPrint('Error marking notification as read: $error');
    });
  }

  @override
  void onClose() {
    notificationsListner?.cancel();
    super.onClose();
  }
}