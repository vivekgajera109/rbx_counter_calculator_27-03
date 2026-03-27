// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_icons.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/model/card_model.dart';
import 'package:rbx_counter/Provider/home_provider.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';
import 'package:rbx_counter/screen/settings_screen.dart';
import 'dart:developer';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  // Unique accent colors for each card
  static const List<Color> _cardAccents = [
    AppColors.neonBlue,
    AppColors.neonPurple,
    AppColors.neonGreen,
    AppColors.neonOrange,
    AppColors.neonPink,
    Color(0xFF6366F1),
    Color(0xFF0EA5E9),
    Color(0xFFEC4899),
  ];

  static const List<IconData> _cardIcons = [
    Icons.calculate_rounded,
    Icons.sports_esports_rounded,
    Icons.style_rounded,
    Icons.quiz_rounded,
    Icons.sports_esports_rounded,
    Icons.casino_rounded,
    Icons.emoji_emotions_rounded,
    Icons.lightbulb_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: "RBX Counter",
        actions: [
          GestureDetector(
            onTap: () async {
              await checkAdsAndOpenUrl(context);
              navigateWithAnimation(context, const SettingScreen());
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.neonBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.neonBlue.withOpacity(0.2),
                ),
              ),
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                AppIcons.settings,
                color: AppColors.neonBlue,
                height: 22,
                width: 22,
              ),
            ),
          ),
        ],
      ),
      body: ChangeNotifierProvider(
        create: (_) => HomeProvider(),
        builder: (context, child) {
          return Consumer2<HomeProvider, WalletProvider>(
              builder: (context, provider, wallet, child) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // ===== LARGE ROBUX COUNTER HERO CARD =====
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF0D2137),
                            const Color(0xFF132F4C),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: AppColors.neonGreen.withOpacity(0.15),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonGreen.withOpacity(0.06),
                            blurRadius: 40,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              // Robux coin icon
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: AppColors.greenGradient,
                                  ),
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.neonGreen
                                          .withOpacity(0.35),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.monetization_on_rounded,
                                  color: AppColors.background,
                                  size: 32,
                                ),
                              ),
                              width15,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Your RBX Balance",
                                      style: TextStyle(
                                        color: AppColors.subTextColor,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    TweenAnimationBuilder<double>(
                                      duration: const Duration(milliseconds: 1500),
                                      curve: Curves.easeOutExpo,
                                      tween: Tween<double>(
                                        begin: 0,
                                        end: wallet.balance.toDouble(),
                                      ),
                                      builder: (context, value, child) {
                                        return Text(
                                          value.toInt().toString(),
                                          style: const TextStyle(
                                            color: AppColors.neonGreen,
                                            fontSize: 36,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1,
                                            height: 1.1,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              // Status badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 7),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.neonGreen.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.neonGreen
                                        .withOpacity(0.2),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 7,
                                      height: 7,
                                      decoration: BoxDecoration(
                                        color: AppColors.neonGreen,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.neonGreen
                                                .withOpacity(0.5),
                                            blurRadius: 6,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Active",
                                      style: TextStyle(
                                        color: AppColors.neonGreen,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Progress bar decoration
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: (wallet.balance % 1000) / 1000,
                              backgroundColor:
                                  AppColors.surfaceLight.withOpacity(0.2),
                              valueColor:
                                  const AlwaysStoppedAnimation<Color>(
                                      AppColors.neonGreen),
                              minHeight: 4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Next milestone",
                                style: TextStyle(
                                  color: AppColors.subTextColor,
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                "${((wallet.balance ~/ 1000) + 1) * 1000} RBX",
                                style: TextStyle(
                                  color: AppColors.neonGreen
                                      .withOpacity(0.7),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ===== QUICK ACTIONS LABEL =====
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 18,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: AppColors.neonGradient,
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "Quick Actions",
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ===== FEATURE CARDS GRID =====
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.items.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1 / 1.05,
                      ),
                      itemBuilder: (context, index) {
                        final item = provider.items[index];
                        final accentColor =
                            _cardAccents[index % _cardAccents.length];
                        final cardIcon =
                            _cardIcons[index % _cardIcons.length];

                        return _HomeFeatureCard(
                          item: item,
                          accentColor: accentColor,
                          fallbackIcon: cardIcon,
                        );
                      },
                    ),
                  ),

                  height10,
                  const NativeAdsScreen(),
                  height20,
                ],
              ),
            );
          });
        },
      ),
    );
  }
}

/// Premium gaming-style feature card for home screen
class _HomeFeatureCard extends StatelessWidget {
  final CardModel item;
  final Color accentColor;
  final IconData fallbackIcon;

  const _HomeFeatureCard({
    required this.item,
    required this.accentColor,
    required this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await checkAdsAndOpenUrl(context)
            .then((value) => log("Link opened"))
            .catchError((error) => log("Error opening link: $error"));

        if (item.destination != null) {
          Future.delayed(const Duration(seconds: 1), () {
            if (item.destination != null) {
              navigateWithAnimation(context, item.destination!);
            }
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.6),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: accentColor.withOpacity(0.12),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon + Ad tag row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon with colored glow
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: accentColor.withOpacity(0.2),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accentColor.withOpacity(0.15),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      item.icon,
                      color: accentColor,
                      width: 26,
                      height: 26,
                    ),
                  ),
                ),
                if (item.showAdsTag)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: accentColor.withOpacity(0.25),
                      ),
                    ),
                    child: Text(
                      'Ad',
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            // Title
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 4),
            // Subtitle
            Text(
              item.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.subTextColor,
                fontSize: 11,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            // Bottom accent line
            Container(
              height: 3,
              width: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [accentColor, accentColor.withOpacity(0.2)],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
