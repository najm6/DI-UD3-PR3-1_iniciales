import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 12,
          backgroundColor: AppColors.primary,
          child: Text(
            'R',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'serif',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'CRÓNICAS RPG',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
            color: AppColors.primary,
          ),
        ),
        const Spacer(),
        Transform.rotate(
          angle: 0.785398, // 45º
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.secondary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
