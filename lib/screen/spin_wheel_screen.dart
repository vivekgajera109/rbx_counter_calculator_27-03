// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/spin_wheel_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_dialog/common_dialog.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class SpinWheelScreen extends StatelessWidget {
  const SpinWheelScreen({super.key});

  void _showResultDialog(BuildContext context, String result) {
    final provider = Provider.of<SpinWheelProvider>(context, listen: false);

    CommonDialog.show(
      context,
      success: result != "0",
      title: result != "0" ? "🎉 Jackpot!" : "😢 Try Again",
      message: result != "0"
          ? "You won $result RBX!\nTotal RBX: ${provider.reward}"
          : "Not a winning spin. Try again!",
      buttonText: result != "0" ? "Claim Reward" : "Spin Again",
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
      AppColors.neonGreen,
      AppColors.neonPink,
    ];

    return Scaffold(
      bottomNavigationBar: BanerAdsScreen(),
      appBar: CommonAppBar(title: "Spin & Wheel", showBackButton: true),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Premium Reward HUD Display
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.neonBlue.withOpacity(0.12),
                      const Color(0xFF132F4C),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.neonBlue.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonBlue.withOpacity(0.08),
                      blurRadius: 30,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.neonBlue.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.neonBlue.withOpacity(0.3),
                            ),
                          ),
                          child: const Icon(Icons.monetization_on_rounded,
                              color: AppColors.neonBlue, size: 28),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Current Reward",
                              style: TextStyle(
                                color: AppColors.subTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${provider.reward} RBX",
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 50),

            // Premium Glowing Wheel Container
            Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring
                Container(
                  width: 330,
                  height: 330,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: AppColors.neonGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.neonPurple.withOpacity(0.3),
                        blurRadius: 60,
                        spreadRadius: 10,
                      ),
                      BoxShadow(
                        color: AppColors.neonBlue.withOpacity(0.2),
                        blurRadius: 40,
                        spreadRadius: -10,
                      ),
                    ],
                  ),
                ),

                // Dark inner ring
                Container(
                  width: 315,
                  height: 315,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surface,
                  ),
                ),

                // Actual Wheel
                Container(
                  width: 295,
                  height: 295,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: FortuneWheel(
                    onAnimationEnd: () {
                      _showResultDialog(context,
                          provider.items[provider.selected].toString());
                    },
                    selected: provider.selectedStream,
                    animateFirst: false,
                    duration: const Duration(seconds: 4),
                    hapticImpact: HapticImpact.heavy,
                    physics: CircularPanPhysics(
                      duration: const Duration(seconds: 4),
                      curve: Curves.easeOutCirc,
                    ),
                    styleStrategy: UniformStyleStrategy(
                      borderColor: AppColors.surface,
                      borderWidth: 3,
                    ),
                    items: [
                      for (var i = 0; i < provider.items.length; i++)
                        FortuneItem(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 30),
                            child: Text(
                              provider.items[i].toString(),
                              style: const TextStyle(
                                fontSize: 22,
                                color: AppColors.white,
                                fontWeight: FontWeight.w800,
                                fontFamily: "Inter",
                              ),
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
                        child: Transform.translate(
                          offset: const Offset(0, -15),
                          child: TriangleIndicator(
                            color: AppColors.neonGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Center hub
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.neonBlue, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.neonBlue.withOpacity(0.5),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.star_rounded,
                        color: AppColors.white, size: 24),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // Spin Button Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: provider.isSpinning
                  ? Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.surface.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: AppColors.neonBlue.withOpacity(0.3)),
                      ),
                      child: const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: AppColors.neonBlue,
                            strokeWidth: 3,
                          ),
                        ),
                      ),
                    )
                  : GestureDetector(
                      onTap: () => provider.spinWheel(),
                      child: Container(
                        width: double.infinity,
                        height: 58,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.neonBlue, AppColors.neonPurple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonBlue.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.play_circle_fill_rounded,
                                color: AppColors.white, size: 26),
                            SizedBox(width: 10),
                            Text(
                              "SPIN NOW",
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
