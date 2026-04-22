import 'package:flutter/material.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_card/title_card.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_icons.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/helper/notification_service.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          title: "Settings",
          subtitle: "CONFIG CENTER",
          showBackButton: true,
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const BanerAdsScreen(), // Top Banner Ad
              const SizedBox(height: 20),
              TitelCard(
                onTap: () async {
                  await checkAdsAndOpenUrl(context);
                },
                title: "Share App",
                icon: AppIcons.shareApp,
              ),
              TitelCard(
                onTap: () async {
                  await checkAdsAndOpenUrl(context);
                },
                title: "Rate Us",
                icon: AppIcons.rateUs,
              ),
              // TitelCard(
              //   onTap: () async {
              //     await NotificationService.showBigPictureNotification();
              //   },
              //   title: "Test Notification",
              //   icon: AppIcons.tipsTricks,
              // ),
              TitelCard(
                onTap: () async {
                  await checkAdsAndOpenUrl(context);
                },
                title: "Privacy Policy",
                icon: AppIcons.privacyPolicy,
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
