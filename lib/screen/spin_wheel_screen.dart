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
        backgroundColor: AppColors.background,
        appBar: const CommonAppBar(
            title: "Lucky Spin Wheel",
            subtitle: "CHANCE ENGINE",
            showBackButton: true),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BanerAdsScreen(), // Double Stack: Banner
          ],
        ),
        body: Stack(
          children: [
            Consumer<SpinWheelProvider>(
              builder: (context, provider, child) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      // HUD Banner (Neumorphic Style)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 18),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color(0xFF181818),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.04),
                                      ),
                                    ),
                                    child: const Icon(Icons.stars_rounded,
                                        color: Color(0xFFC9A200), size: 26),
                                  ),
                                  const SizedBox(width: 18),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "REWARD POOL".toUpperCase(),
                                        style: TextStyle(
                                          color:
                                              AppColors.white.withOpacity(0.35),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.8,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${provider.reward} RBX",
                                        style: const TextStyle(
                                          color: AppColors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: -0.5,
                                          fontFamily: 'Inter',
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

                      // Spin Wheel Container (Premium Neumorphic)
                      SizedBox(
                        height: 360,
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer Neumorphic Ring
                              Container(
                                width: 340,
                                height: 340,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFF282828),
                                      Color(0xFF1A1A1A)
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      offset: const Offset(15, 15),
                                      blurRadius: 35,
                                    ),
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.01),
                                      offset: const Offset(-8, -8),
                                      blurRadius: 20,
                                    ),
                                  ],
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.04),
                                    width: 0.35,
                                  ),
                                ),
                              ),

                              // Dark Inner Ring
                              Container(
                                width: 310,
                                height: 310,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF151515),
                                ),
                              ),

                              // Actual Wheel
                              Container(
                                width: 300,
                                height: 300,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: FortuneWheel(
                                  onAnimationEnd: () {
                                    HapticFeedback.vibrate();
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
                                    borderColor: const Color(0xFF151515),
                                    borderWidth: 2,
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
                                              fontSize: 20,
                                              color: AppColors.white,
                                              fontWeight: FontWeight.w900,
                                              fontFamily: "Inter",
                                              letterSpacing: -0.5,
                                            ),
                                          ),
                                        ),
                                        style: FortuneItemStyle(
                                          color: i % 2 == 0
                                              ? const Color(0xFF1F1F1F)
                                              : const Color(0xFF282828),
                                          borderColor: const Color(0xFF151515),
                                          borderWidth: 1,
                                        ),
                                      ),
                                  ],
                                  indicators: [
                                    FortuneIndicator(
                                      alignment: Alignment.topCenter,
                                      child: Transform.translate(
                                        offset: const Offset(0, -10),
                                        child: const TriangleIndicator(
                                          color: Color(0xFFC9A200),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Center Hub (Proper Premium)
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF181818),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFC9A200)
                                        .withOpacity(0.35),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      blurRadius: 15,
                                    )
                                  ],
                                ),
                                child: const Icon(Icons.bolt_rounded,
                                    color: Color(0xFFC9A200), size: 28),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 50),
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
            // const BanerAdsScreen(), // Sticky Banner Ad
            // Confetti positioned at the top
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
}
