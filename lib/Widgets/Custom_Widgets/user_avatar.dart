
import 'package:flutter/material.dart';

import '../../App/Theme/app_colors.dart';

/// Circle with the first letter of the name + green dot when online
class UserAvatar extends StatelessWidget {
  final String initial;
  final bool isOnline;
  final double radius;

  const UserAvatar({
    super.key,
    required this.initial,
    this.isOnline = false,
    this.radius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.primaryColor.withValues(alpha: 0.12),
          child: Text(
            initial,
            style: TextStyle(
              fontSize: radius * 0.8,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: radius * 0.55,
              height: radius * 0.55,
              decoration: BoxDecoration(
                color: AppColors.onlineColor,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surfaceColor, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}