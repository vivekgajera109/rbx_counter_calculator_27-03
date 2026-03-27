// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_style.dart';

class TipsAndTricksDescriptionScreen extends StatelessWidget {
  final String title;
  final String description;
  const TipsAndTricksDescriptionScreen(
      {super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: "Tips & Tricks", showBackButton: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Title card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.7),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.neonBlue.withOpacity(0.12),
              ),
            ),
            child: Text(
              title,
              style: AppTextStyle.bold20.copyWith(
                color: AppColors.neonBlue,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Description
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.4),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              description,
              style: AppTextStyle.normalRegular15.copyWith(
                color: AppColors.subTextColor,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
