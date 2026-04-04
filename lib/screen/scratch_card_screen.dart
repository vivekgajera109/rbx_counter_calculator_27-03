// ignore_for_file: deprecated_member_use

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/scratch_provider.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_dialog/common_dialog.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:scratcher/scratcher.dart';

class ScratchCardScreen extends StatefulWidget {
  const ScratchCardScreen({super.key});

  @override
  State<ScratchCardScreen> createState() => _ScratchCardScreenState();
}

class _ScratchCardScreenState extends State<ScratchCardScreen> {
  int currentCard = 1;
  bool isScratched = false;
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

  void _showResultDialog(BuildContext context) {
    final provider = Provider.of<ScratchProvider>(context, listen: false);
    final wallet = Provider.of<WalletProvider>(context, listen: false);

    if (provider.lastSuccess) {
      _confettiController.play();
      wallet.addBalance(provider.lastReward);
    }

    CommonDialog.show(
      context,
      success: provider.lastSuccess,
      title: provider.lastSuccess ? "🎉 Jackpot!" : "😢 Try Again",
      message: provider.lastSuccess
          ? "You won ${provider.lastReward} RBX!\nTotal RBX: ${provider.reward}"
          : "Not a winning card. Try again!",
      buttonText: provider.lastSuccess ? "Claim Reward" : "Retry",
      lottieAsset: provider.lastSuccess ? 'assets/lottie/Trophy.json' : null,
      onButtonPressed: () {
        Navigator.pop(context);
        setState(() {
          isScratched = false;
          if (provider.lastSuccess) currentCard++;
        });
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
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BanerAdsScreen(), // Double Stack: Banner
          ],
        ),
        appBar: const CommonAppBar(
            title: "Scratch Card",
            subtitle: "WIN REWARDS",
            showBackButton: true),
        body: Stack(
          children: [
            const Align(
              alignment: Alignment.topCenter,
              child: BanerAdsScreen(), // Top Banner Ad
            ),
            ChangeNotifierProvider(
              create: (_) => ScratchProvider(),
              builder: (context, child) {
                return Consumer<ScratchProvider>(
                    builder: (context, provider, child) {
                  return Column(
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
                                    child: const Icon(
                                        Icons.monetization_on_rounded,
                                        color: Color(0xFFC9A200),
                                        size: 26),
                                  ),
                                  const SizedBox(width: 18),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "CURRENT REWARD".toUpperCase(),
                                        style: TextStyle(
                                          color: AppColors.white
                                              .withOpacity(0.35),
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

                      // Instructions Indicator (Subtle Neumorphic)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFFC9A200).withOpacity(0.25),
                              width: 0.8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.touch_app_rounded,
                                color: Color(0xFFC9A200), size: 16),
                            const SizedBox(width: 10),
                            Text(
                              "RUB THE FOIL TO SCRATCH".toUpperCase(),
                              style: const TextStyle(
                                color: Color(0xFFC9A200),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 45),
                      Expanded(
                          child: Center(
                              child: _buildScratchCard(context, provider))),
                      const SizedBox(height: 30),
                    ],
                  );
                });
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

  Widget _buildScratchCard(BuildContext context, ScratchProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF282828), Color(0xFF1A1A1A)],
        ),
        borderRadius: BorderRadius.circular(36),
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
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
              color: const Color(0xFFC9A200).withOpacity(0.15), width: 1.0),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Scratcher(
            image: Image.asset(
              "assets/icons/scratch_overlay.jpeg",
              fit: BoxFit.cover,
              color: const Color(0xFF1A1A1A).withOpacity(0.96),
              colorBlendMode: BlendMode.srcOver,
            ),
            brushSize: 60,
            threshold: 45,
            color: AppColors.background,
            onThreshold: () {
              if (!isScratched) {
                HapticFeedback.vibrate();
                setState(() => isScratched = true);
                Future.delayed(const Duration(milliseconds: 300), () {
                  _showResultDialog(context);
                });
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              height: 270,
              width: 320,
              decoration: BoxDecoration(
                color: const Color(0xFF111111),
                gradient: provider.lastSuccess
                    ? LinearGradient(
                        colors: [
                          const Color(0xFFC9A200).withOpacity(0.08),
                          const Color(0xFF111111),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    provider.lastSuccess ? "WINNER" : "TRY AGAIN",
                    style: TextStyle(
                      fontFamily: "Inter",
                      letterSpacing: 4,
                      fontWeight: FontWeight.w900,
                      color: provider.lastSuccess
                          ? const Color(0xFFC9A200)
                          : AppColors.white.withOpacity(0.15),
                      fontSize: provider.lastSuccess ? 32 : 24,
                    ),
                  ),
                  if (provider.lastSuccess) ...[
                    const SizedBox(height: 12),
                    Text(
                      "+${provider.lastReward} RBX",
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
