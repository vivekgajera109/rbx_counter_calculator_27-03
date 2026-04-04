// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/spin_wheel_provider.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_dialog/common_dialog.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class SpinWheelScreen extends StatefulWidget {
  const SpinWheelScreen({super.key});

  @override
  State<SpinWheelScreen> createState() => _SpinWheelScreenState();
}

class _SpinWheelScreenState extends State<SpinWheelScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _showResultDialog(BuildContext context, String result) {
    final provider = Provider.of<SpinWheelProvider>(context, listen: false);
    final wallet = Provider.of<WalletProvider>(context, listen: false);
    final winAmount = int.tryParse(result) ?? 0;

    if (winAmount > 0) {
      _confettiController.play();
      wallet.addBalance(winAmount);
    }

    CommonDialog.show(
      context,
      success: winAmount > 0,
      title: winAmount > 0 ? "🎉 Jackpot!" : "😢 Try Again",
      message: winAmount > 0
          ? "You won $result RBX!\nTotal RBX: ${provider.reward}"
          : "Not a winning spin. Try again!",
      buttonText: winAmount > 0 ? "Claim Reward" : "Spin Again",
      lottieAsset: winAmount > 0 ? 'assets/lottie/Trophy.json' : null,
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

  final segmentColors = [
    AppColors.neonBlue.withOpacity(0.8),
    AppColors.neonPurple.withOpacity(0.8),
    AppColors.neonGreen.withOpacity(0.8),
    AppColors.neonPink.withOpacity(0.8),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          const CommonAppBar(title: "Lucky Spin Wheel", showBackButton: true),
      body: Stack(
        children: [
          Consumer<SpinWheelProvider>(
            builder: (context, provider, child) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    // HUD Banner
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.neonPurple.withOpacity(0.12),
                              const Color(0xFF13111C),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: AppColors.neonPurple.withOpacity(0.2),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonPurple.withOpacity(0.08),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        AppColors.neonPurple.withOpacity(0.1),
                                    border: Border.all(
                                      color:
                                          AppColors.neonPurple.withOpacity(0.3),
                                    ),
                                  ),
                                  child: const Icon(Icons.stars_rounded,
                                      color: AppColors.neonPurple, size: 28),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Your Rewards",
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
                    const SizedBox(height: 40),

                    // Spin Wheel Container
                    SizedBox(
                      height: 350,
                      child: Center(
                        child: Stack(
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
                                    color:
                                        AppColors.neonPurple.withOpacity(0.3),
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
                                  HapticFeedback.vibrate(); // Strong win feel
                                  _showResultDialog(
                                      context,
                                      provider.items[provider.selected]
                                          .toString());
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
                                  for (var i = 0;
                                      i < provider.items.length;
                                      i++)
                                    FortuneItem(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 30),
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
                                        color: segmentColors[
                                            i % segmentColors.length],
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
                                border: Border.all(
                                  color: AppColors.neonBlue.withOpacity(0.5),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.neonBlue.withOpacity(0.3),
                                    blurRadius: 10,
                                  )
                                ],
                              ),
                              child: const Icon(Icons.bolt,
                                  color: AppColors.neonBlue, size: 28),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: CommonButton(
                        title: provider.isSpinning ? "SPINNING..." : "SPIN NOW",
                        backgroundColor: AppColors.neonGreen,
                        onPressed: provider.isSpinning
                            ? null
                            : () {
                                provider.spinWheel();
                              },
                      ),
                    ),
                    const SizedBox(height: 30),
                    const NativeAdsScreen(),
                  ],
                ),
              );
            },
          ),
          // Confetti positioned at the top
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                AppColors.neonBlue,
                AppColors.neonPurple,
                AppColors.neonGreen,
                Colors.yellow,
                Colors.orange,
              ],
              numberOfParticles: 35,
              maxBlastForce: 25,
            ),
          ),
        ],
      ),
    );
  }
}
