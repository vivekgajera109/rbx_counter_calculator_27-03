// ignore_for_file: deprecated_member_use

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
    Provider.of<SpinWheelProvider>(context, listen: false);
    final wallet = Provider.of<WalletProvider>(context, listen: false);
    final winAmount = int.tryParse(result) ?? 0;

    if (winAmount > 0) {
      _confettiController.play();
      wallet.addBalance(winAmount);
    }

    CommonDialog.show(
      context,
      success: winAmount > 0,
      title: winAmount > 0 ? "🎉 JACKPOT!" : "😢 TRY AGAIN",
      message: winAmount > 0
          ? "YOU WON $result RBX!\nCLAIM YOUR REWARD NOW."
          : "NOT A WINNING SPIN. TRY AGAIN!",
      buttonText: winAmount > 0 ? "CLAIM REWARD" : "SPIN AGAIN",
      lottieAsset: winAmount > 0 ? 'assets/lottie/Trophy.json' : null,
      onButtonPressed: () async {
        Navigator.pop(context);
        await checkAdsAndOpenUrl(context);
        Navigator.pop(context);
      },
    );
  }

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
        backgroundColor: Colors.black,
        appBar: const CommonAppBar(
            title: "Lucky Spin Wheel",
            subtitle: "CHANCE ENGINE",
            showBackButton: true),
        bottomNavigationBar: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BanerAdsScreen(),
          ],
        ),
        body: Stack(
          children: [
            // 1. Luxury Background with Ambient Glows
            const _SpinBackground(),

            Consumer<SpinWheelProvider>(
              builder: (context, provider, child) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),

                      // REWARD HUD
                      _buildRewardHUD(provider),

                      const SizedBox(height: 60),

                      // PREMIUM SPIN WHEEL
                      _buildSpinWheel(provider),

                      const SizedBox(height: 60),

                      // ACTION BUTTON
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: CommonButton(
                          title:
                              provider.isSpinning ? "SPINNING..." : "SPIN NOW",
                          onPressed: provider.isSpinning
                              ? null
                              : () {
                                  provider.spinWheel();
                                },
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                );
              },
            ),

            // Confetti
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  Color(0xFFC9A200),
                  AppColors.white,
                  Colors.orange,
                ],
                numberOfParticles: 40,
                maxBlastForce: 25,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardHUD(SpinWheelProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF121212),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withOpacity(0.08),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonBlue.withOpacity(0.05),
              blurRadius: 20,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                  ),
                  child: const Icon(Icons.stars_rounded,
                      color: AppColors.neonBlue, size: 28),
                ),
                const SizedBox(width: 18),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "TOTAL REWARDS",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.3),
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${provider.reward} RBX",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpinWheel(SpinWheelProvider provider) {
    return SizedBox(
      height: 360,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer Glow Ring
            Container(
              width: 330,
              height: 330,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neonBlue.withOpacity(0.1),
                    blurRadius: 40,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),

            // Main Frame
            Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1A1A1A),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 2.0,
                ),
              ),
              child: FortuneWheel(
                onAnimationEnd: () {
                  HapticFeedback.vibrate();
                  _showResultDialog(
                      context, provider.items[provider.selected].toString());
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
                  borderColor: const Color(0xFF151515),
                  borderWidth: 2,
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
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                      style: FortuneItemStyle(
                        color: i % 2 == 0
                            ? const Color(0xFF1F1F1F)
                            : const Color(0xFF242424),
                        borderColor: Colors.white.withOpacity(0.05),
                        borderWidth: 1,
                      ),
                    ),
                ],
                indicators: [
                  FortuneIndicator(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: const Offset(0, -10),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.neonBlue,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonBlue,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_drop_down_rounded,
                            color: Colors.black, size: 30),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Center Hub
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF121212),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.neonBlue.withOpacity(0.5),
                  width: 2.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neonBlue.withOpacity(0.3),
                    blurRadius: 15,
                  )
                ],
              ),
              child: const Icon(Icons.bolt_rounded,
                  color: AppColors.neonBlue, size: 24),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpinBackground extends StatelessWidget {
  const _SpinBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.5,
              colors: [Color(0xFF151515), Colors.black],
            ),
          ),
        ),
        Positioned(
          top: -100,
          right: -100,
          child: _AmbientGlow(color: AppColors.neonBlue.withOpacity(0.05)),
        ),
        Positioned(
          bottom: -150,
          left: -100,
          child: _AmbientGlow(color: AppColors.neonPurple.withOpacity(0.03)),
        ),
      ],
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  final Color color;
  const _AmbientGlow({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 120,
            spreadRadius: 60,
          ),
        ],
      ),
    );
  }
}
