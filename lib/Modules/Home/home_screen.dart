
import 'package:chat_app/Modules/Home/profile_tab.dart';
import 'package:chat_app/Modules/Notifications/notifications_screen.dart';
import 'package:chat_app/Modules/chat/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final controller=Get.find<HomeController>();

    return  Obx(
            ()=>
            Scaffold(
              body: IndexedStack(
                index: controller.tabIndex.value,
                children: const [
                  ChatScreen(),
                  NotificationsScreen(),
                  ProfileTab(),
                ],
              ),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: controller.tabIndex.value,
                onTap: controller.changeTab ,
                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.chat_bubble_outline),
                    activeIcon: Icon(Icons.chat_bubble),
                    label: 'Chats',
                  ),
                  BottomNavigationBarItem(
                    icon: Badge(
                      isLabelVisible: controller.totalUnread > 0,
                      label: Text('${controller.totalUnread}'),
                      child: const Icon(Icons.notifications_outlined),
                    ),
                    activeIcon: const Icon(Icons.notifications),
                    label: 'Notifications',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    activeIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            )
    );
  }
}