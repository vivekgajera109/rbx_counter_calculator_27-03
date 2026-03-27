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
import 'package:rbx_counter/provider/home_provider.dart';
import 'package:rbx_counter/screen/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../common/common_card/professional_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int totalReward = 0;

  @override
  void initState() {
    super.initState();
    _loadReward();
  }

  Future<void> _loadReward() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      totalReward = prefs.getInt("reward") ?? 0;
    });
  }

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
            final homeItems = context.watch<HomeProvider>().items;
            final int totalSections = (homeItems.length / 5).ceil();
            return Consumer<HomeProvider>(builder: (context, provider, child) {
              _loadReward();
              return Column(
                children: [
                  // ===== LARGE ROBUX COUNTER CARD =====
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 15, 15, 5),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.neonGreen.withOpacity(0.12),
                            AppColors.neonBlue.withOpacity(0.08),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.neonGreen.withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonGreen.withOpacity(0.08),
                            blurRadius: 30,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.greenGradient,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppColors.neonGreen.withOpacity(0.3),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.monetization_on_rounded,
                              color: AppColors.background,
                              size: 30,
                            ),
                          ),
                          width15,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Total RBX Reward",
                                  style: TextStyle(
                                    color: AppColors.subTextColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                height05,
                                Text(
                                  "$totalReward RBX",
                                  style: const TextStyle(
                                    color: AppColors.neonGreen,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.neonGreen.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.trending_up_rounded,
                                  color: AppColors.neonGreen,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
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
                    ),
                  ),
                  // ===== FEATURE GRID =====
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(15),
                      itemCount: totalSections,
                      itemBuilder: (context, sectionIndex) {
                        final startIndex = sectionIndex * 5;
                        final endIndex =
                            (startIndex + 5).clamp(0, homeItems.length);
                        final sectionItems =
                            homeItems.sublist(startIndex, endIndex);

                        final fullWidthItem =
                            sectionItems.isNotEmpty ? sectionItems[0] : null;
                        final gridItems = sectionItems.length > 1
                            ? sectionItems.sublist(1)
                            : [];

                        return Column(
                          children: [
                            if (fullWidthItem != null) ...[
                              ProfessionalCard(
                                card: fullWidthItem,
                                title: fullWidthItem.title,
                                subtitle: fullWidthItem.subtitle,
                                icon: fullWidthItem.icon,
                                showAdsTag: fullWidthItem.showAdsTag,
                                isFullWidth: true,
                              ),
                              height10,
                              const NativeAdsScreen(),
                              height10,
                            ],
                            if (gridItems.isNotEmpty)
                              GridView.builder(
                                shrinkWrap: true,
                                physics:
                                    const NeverScrollableScrollPhysics(),
                                itemCount: gridItems.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                  childAspectRatio: 1 / 1,
                                ),
                                itemBuilder: (context, index) {
                                  final item = gridItems[index];
                                  return ProfessionalCard(
                                    card: item,
                                    title: item.title,
                                    subtitle: item.subtitle,
                                    icon: item.icon,
                                    showAdsTag: item.showAdsTag,
                                    isFullWidth: false,
                                  );
                                },
                              ),
                            height10,
                          ],
                        );
                      },
                    ),
                  ),
                ],
              );
            });
          }),
    );
  }
}
