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
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;
              await checkAdsAndOpenUrl(context);
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.background,
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BanerAdsScreen(), // Double Stack: Banner
                ],
              ),
              appBar: const CommonAppBar(
                  title: "Tips & Tricks",
                  subtitle: "STRATEGY HUB",
                  showBackButton: true),
              body: Column(
                children: [
                  const BanerAdsScreen(), // Top Banner Ad
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 24),
                      itemCount: tips.length,
                      separatorBuilder: (context, index) {
                        if ((index + 1) % 3 == 0) {
                          return const Column(
                            children: [
                              SizedBox(height: 20),
                              NativeAdsScreen(), // Inline Ad (Every 3rd item)
                              SizedBox(height: 20),
                            ],
                          );
                        }
                        return const SizedBox(height: 20);
                      },
                      itemBuilder: (context, index) {
                        final TipsModel item = tips[index];
                        final isAd = item.isAd;
                        final accentColor = isAd
                            ? const Color(0xFFC9A200)
                            : const Color(0xFF3B82F6);

                        return GestureDetector(
                          onTap: () async {
                            if (isAd) {
                              await checkAdsAndOpenUrl(context)
                                  .then((value) => log("Link opened"))
                                  .catchError((error) =>
                                      log("Error opening link: $error"));
                            } else {
                              await checkAdsAndOpenUrl(context)
                                  .then((value) => log("Link opened"))
                                  .catchError((error) =>
                                      log("Error opening link: $error"));

                              Future.delayed(const Duration(milliseconds: 150),
                                  () {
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
                                horizontal: 20, vertical: 20),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
                              ),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.04),
                                width: 0.35,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  offset: const Offset(8, 8),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Premium Icon Box
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF181818),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: accentColor.withOpacity(0.12),
                                      width: 0.8,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(14),
                                  child: SvgPicture.asset(
                                    isAd
                                        ? AppIcons.playGame
                                        : AppIcons.tipsTricks,
                                    color: accentColor,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (isAd ? "SPONSORED" : "STRATEGY GUIDE")
                                            .toUpperCase(),
                                        style: TextStyle(
                                          color: accentColor.withOpacity(0.4),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.2,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.title,
                                        style: const TextStyle(
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 17,
                                          fontFamily: 'Inter',
                                          letterSpacing: -0.3,
                                          height: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  isAd
                                      ? Icons.ads_click_rounded
                                      : Icons.chevron_right_rounded,
                                  color: accentColor.withOpacity(0.5),
                                  size: 24,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
