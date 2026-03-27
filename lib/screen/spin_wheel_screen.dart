// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/spin_wheel_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/common/common_dialog/common_dialog.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class SpinWheelScreen extends StatelessWidget {
  const SpinWheelScreen({super.key});

  void _showResultDialog(BuildContext context, String result) {
    final provider = Provider.of<SpinWheelProvider>(context, listen: false);

    CommonDialog.show(
      context,
      success: result != "0",
      title: result != "0" ? "🎉 Congratulations!" : "😢 Try Again",
      message: result != "0"
          ? "You won $result RBX!\nTotal RBX: ${provider.reward}"
          : "This card was not successful. Try again!",
      buttonText: result != "0" ? "Add Wallet" : "Retry",
      lottieAsset: result != "0" ? 'assets/lottie/Trophy.json' : null,
      onButtonPressed: () async {
        Navigator.pop(context);
        await checkAdsAndOpenUrl(context)
            .then(
              (value) => log("Link opened"),
            )
            .catchError(
              (error) => log("Error opening link: $error"),
            );
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SpinWheelProvider>();

    // Alternating neon colors for wheel segments
    final List<Color> segmentColors = [
      AppColors.neonBlue,
      AppColors.neonPurple,
      const Color(0xFF6366F1),
      const Color(0xFF0EA5E9),
    ];

    return Scaffold(
      bottomNavigationBar: BanerAdsScreen(),
      appBar: CommonAppBar(title: "Spin & Wheel", showBackButton: true),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          height10,
          // Reward display card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.7),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.neonGreen.withOpacity(0.15),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.monetization_on_rounded,
                      color: AppColors.neonGreen, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    "RBX Reward: ${provider.reward}",
                    style: const TextStyle(
                      color: AppColors.neonGreen,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          height20,
          height20,
          // Wheel with glow
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.neonBlue.withOpacity(0.15),
                  blurRadius: 40,
                  spreadRadius: 5,
                ),
                BoxShadow(
                  color: AppColors.neonPurple.withOpacity(0.1),
                  blurRadius: 60,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: SizedBox(
              height: 300,
              child: FortuneWheel(
                onAnimationEnd: () {
                  _showResultDialog(
                      context, provider.items[provider.selected].toString());
                },
                selected: provider.selectedStream,
                animateFirst: false,
                duration: const Duration(seconds: 4),
                hapticImpact: HapticImpact.medium,
                physics: CircularPanPhysics(
                  duration: const Duration(seconds: 4),
                  curve: Curves.decelerate,
                ),
                styleStrategy: UniformStyleStrategy(
                  borderColor: AppColors.surface,
                  borderWidth: 2,
                ),
                items: [
                  for (var i = 0; i < provider.items.length; i++)
                    FortuneItem(
                      child: Text(
                        provider.items[i].toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: FortuneItemStyle(
                        color: segmentColors[i % segmentColors.length],
                        borderColor: AppColors.surface,
                        borderWidth: 2,
                      ),
                    ),
                ],
                indicators: <FortuneIndicator>[
                  FortuneIndicator(
                    alignment: Alignment.topCenter,
                    child: TriangleIndicator(
                      color: AppColors.neonGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: provider.isSpinning
                ? const Column(
                    children: [
                      CircularProgressIndicator(color: AppColors.neonBlue),
                    ],
                  )
                : CommonOutlineButton(
                    title: "🎡 Spin Now",
                    onTap:
                        provider.isSpinning ? null : () => provider.spinWheel(),
                  ),
          ),
        ],
      ),
    );
  }
}
