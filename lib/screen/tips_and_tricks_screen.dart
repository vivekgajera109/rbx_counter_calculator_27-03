// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/tips_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_icons.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'tips_and_tricks_description_screen.dart';

class TipsAndTricksScreen extends StatelessWidget {
  const TipsAndTricksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => TipsProvider(),
        builder: (context, child) {
          final tips = context.watch<TipsProvider>().tips;
          return Scaffold(
            bottomNavigationBar: BanerAdsScreen(),
            appBar:
                CommonAppBar(title: "Tips & Tricks", showBackButton: true),
            body: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: tips.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final TipsModel item = tips[index];
                final isAd = item.isAd;
                final accentColor = isAd ? AppColors.neonPurple : AppColors.neonBlue;

                return GestureDetector(
                  onTap: () async {
                    if (isAd) {
                      await checkAdsAndOpenUrl(context)
                          .then((value) => log("Link opened"))
                          .catchError((error) => log("Error opening link: $error"));
                    } else {
                      await checkAdsAndOpenUrl(context)
                          .then((value) => log("Link opened"))
                          .catchError((error) => log("Error opening link: $error"));

                      Future.delayed(const Duration(seconds: 1), () {
                        navigateWithAnimation(
                            context,
                            TipsAndTricksDescriptionScreen(
                                title: item.title,
                                description: item.description ?? ""));
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: accentColor.withOpacity(0.15),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: accentColor.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Giant Glowing Icon Box
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: accentColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: accentColor.withOpacity(0.2),
                            ),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: SvgPicture.asset(
                            isAd ? AppIcons.playGame : AppIcons.tipsTricks,
                            color: accentColor,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isAd ? "SPONSORED" : "STRATEGY GUIDE",
                                style: TextStyle(
                                  color: accentColor.withOpacity(0.8),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.title,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isAd)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.neonPurple.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.neonPurple.withOpacity(0.3),
                              ),
                            ),
                            child: const Text(
                              'Ad',
                              style: TextStyle(
                                color: AppColors.neonPurple,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        else
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceLight.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: AppColors.neonBlue,
                                size: 14,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        });
  }
}
