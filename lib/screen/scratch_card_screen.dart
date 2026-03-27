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
    return Scaffold(
      bottomNavigationBar: const BanerAdsScreen(),
      appBar: const CommonAppBar(title: "Scratch Card", showBackButton: true),
      body: Stack(
        children: [
          ChangeNotifierProvider(
            create: (_) => ScratchProvider(),
            builder: (context, child) {
              return Consumer<ScratchProvider>(
                  builder: (context, provider, child) {
                return Column(
                  children: [
                    const SizedBox(height: 16),
                    // HUD Banner (Identical to SpinWheel premium HUD)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 16),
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
                                    color: AppColors.neonBlue.withOpacity(0.1),
                                    border: Border.all(
                                      color:
                                          AppColors.neonBlue.withOpacity(0.3),
                                    ),
                                  ),
                                  child: const Icon(
                                      Icons.monetization_on_rounded,
                                      color: AppColors.neonBlue,
                                      size: 28),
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
                    const SizedBox(height: 40),

                    // Instructions Indicator
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.neonPurple.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppColors.neonPurple.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.touch_app_rounded,
                              color: AppColors.neonPurple, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            "Rub the foil to scratch",
                            style: TextStyle(
                              color: AppColors.neonPurple,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                    Expanded(
                        child: Center(
                            child: _buildScratchCard(context, provider))),
                    const SizedBox(height: 20),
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

  Widget _buildScratchCard(BuildContext context, ScratchProvider provider) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.4),
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonPurple.withOpacity(0.15),
            blurRadius: 50,
            spreadRadius: 5,
          ),
          BoxShadow(
            color: AppColors.neonBlue.withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: AppColors.neonPurple.withOpacity(0.4),
          width: 2.5,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
              color: AppColors.neonBlue.withOpacity(0.3), width: 1.5),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Scratcher(
            image: Image.asset(
              "assets/icons/scratch_overlay.jpeg",
              fit: BoxFit.cover,
              color: const Color(0xFF132F4C)
                  .withOpacity(0.95), // Premium dark tint
              colorBlendMode: BlendMode
                  .srcOver, // Tints the JPEG to match the dark theme
            ),
            brushSize: 55, // Bigger brush for easier scratching
            threshold: 45, // Quicker reveal
            color: AppColors.background,
            onThreshold: () {
              if (!isScratched) {
                HapticFeedback.vibrate(); // Feel the reveal
                setState(() => isScratched = true);
                Future.delayed(const Duration(milliseconds: 300), () {
                  _showResultDialog(context);
                });
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              height: 260,
              width: 320,
              decoration: BoxDecoration(
                gradient: provider.lastSuccess
                    ? LinearGradient(
                        colors: [
                          AppColors.neonGreen.withOpacity(0.25),
                          const Color(0xFF0F172A),
                          AppColors.neonBlue.withOpacity(0.15),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: [
                          AppColors.surfaceLight.withOpacity(0.3),
                          AppColors.background,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
              ),
              alignment: Alignment.center,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Background grid accent for premium look
                  if (provider.lastSuccess)
                    Opacity(
                      opacity: 0.1,
                      child: GridPaper(
                        color: AppColors.neonGreen,
                        divisions: 2,
                        subdivisions: 2,
                      ),
                    ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        provider.lastSuccess ? "WINNER" : "TRY AGAIN",
                        style: TextStyle(
                          fontFamily: "Inter",
                          letterSpacing: 3,
                          fontWeight: FontWeight.w900,
                          color: provider.lastSuccess
                              ? AppColors.neonGreen
                              : AppColors.subTextColor.withOpacity(0.6),
                          fontSize: provider.lastSuccess ? 28 : 22,
                          shadows: provider.lastSuccess
                              ? [
                                  Shadow(
                                      color: AppColors.neonGreen,
                                      blurRadius: 15)
                                ]
                              : null,
                        ),
                      ),
                      if (provider.lastSuccess) ...[
                        const SizedBox(height: 8),
                        Text(
                          "+${provider.lastReward} RBX",
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
