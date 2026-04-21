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
      title: provider.lastSuccess ? "🎉 JACKPOT!" : "😢 TRY AGAIN",
      message: provider.lastSuccess
          ? "YOU WON ${provider.lastReward} RBX!\nCLAIM YOUR REWARD NOW."
          : "NOT A WINNING CARD. TRY AGAIN!",
      buttonText: provider.lastSuccess ? "CLAIM REWARD" : "RETRY",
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
        backgroundColor: Colors.black,
        appBar: const CommonAppBar(
            title: "SCRATCH & WIN",
            subtitle: "FORTUNE ENGINE",
            showBackButton: true),
        bottomNavigationBar: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BanerAdsScreen(),
          ],
        ),
        body: Stack(
          children: [
            // 1. Premium Background with Ambient Glows
            const _ScratchBackground(),

            ChangeNotifierProvider(
              create: (_) => ScratchProvider(),
              builder: (context, child) {
                return Consumer<ScratchProvider>(
                  builder: (context, provider, child) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),

                          // REWARD HUD
                          _buildRewardHUD(provider),

                          const SizedBox(height: 40),

                          // INSTRUCTIONS
                          _buildInstructions(),

                          const SizedBox(height: 40),

                          // SCRATCH CARD AREA
                          Center(
                            child: _buildScratchCard(context, provider),
                          ),

                          const SizedBox(height: 40),
                          const NativeAdsScreen(),
                          const SizedBox(height: 40),
                        ],
                      ),
                    );
                  },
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
                  AppColors.neonBlue,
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

  Widget _buildRewardHUD(ScratchProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withOpacity(0.08),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonPurple.withOpacity(0.05),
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
                  child: const Icon(Icons.auto_awesome_rounded,
                      color: AppColors.neonPurple, size: 28),
                ),
                const SizedBox(width: 18),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "SESSION REWARD",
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

  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.neonBlue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neonBlue.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.fingerprint_rounded,
              color: AppColors.neonBlue, size: 18),
          const SizedBox(width: 12),
          Text(
            "SCRATCH THE FOIL TO UNVEIL".toUpperCase(),
            style: const TextStyle(
              color: AppColors.neonBlue,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScratchCard(BuildContext context, ScratchProvider provider) {
    return Container(
      width: 340,
      height: 300,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(44),
        border: Border.all(
          color: AppColors.accentGold.withOpacity(0.2),
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentGold.withOpacity(0.15),
            blurRadius: 40,
            spreadRadius: -10,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            offset: const Offset(0, 20),
            blurRadius: 40,
            spreadRadius: -10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Scratcher(
          image: Image.asset(
            'assets/images/scratch_cover.png',
            fit: BoxFit.cover,
          ),
          brushSize: 60,
          threshold: 45,
          color: Colors.transparent, // Ensures the image is primary
          onThreshold: () {
            if (!isScratched) {
              HapticFeedback.heavyImpact();
              setState(() => isScratched = true);
              Future.delayed(const Duration(milliseconds: 300), () {
                _showResultDialog(context);
              });
            }
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: provider.lastSuccess
                    ? [const Color(0xFF2C2C2C), const Color(0xFF0F0F0F)]
                    : [const Color(0xFF1A0000), const Color(0xFF0F0000)],
              ),
            ),
            child: Stack(
              children: [
                // Subtle Prize Pattern
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.05,
                    child: CustomPaint(
                      painter: _PrizePatternPainter(),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: provider.lastSuccess
                              ? AppColors.neonBlue.withOpacity(0.1)
                              : Colors.red.withOpacity(0.1),
                        ),
                        child: Icon(
                          provider.lastSuccess
                              ? Icons.workspace_premium_rounded
                              : Icons.sentiment_very_dissatisfied_rounded,
                          color: provider.lastSuccess
                              ? AppColors.neonBlue
                              : Colors.redAccent,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: provider.lastSuccess
                              ? [AppColors.neonBlue, Colors.white]
                              : [Colors.white24, Colors.white12],
                        ).createShader(bounds),
                        child: Text(
                          provider.lastSuccess ? "WINNER" : "EMPTY",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                      ),
                      if (provider.lastSuccess) ...[
                        const SizedBox(height: 4),
                        Text(
                          "+${provider.lastReward} RBX",
                          style: TextStyle(
                            color: AppColors.neonBlue.withOpacity(0.9),
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PrizePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (var i = 0; i < 20; i++) {
        final x = (i * 77) % size.width;
        final y = (i * 123) % size.height;
        canvas.drawCircle(Offset(x, y), 20, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ScratchBackground extends StatelessWidget {
  const _ScratchBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.bottomCenter,
              radius: 1.5,
              colors: [Color(0xFF121212), Colors.black],
            ),
          ),
        ),
        Positioned(
          top: -150,
          left: -50,
          child: _AmbientGlow(color: AppColors.neonPurple.withOpacity(0.04)),
        ),
        Positioned(
          bottom: 100,
          right: -100,
          child: _AmbientGlow(color: AppColors.neonBlue.withOpacity(0.03)),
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
            blurRadius: 100,
            spreadRadius: 50,
          ),
        ],
      ),
    );
  }
}
