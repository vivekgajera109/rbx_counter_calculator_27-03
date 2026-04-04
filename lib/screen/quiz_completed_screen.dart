// ignore_for_file: deprecated_member_use

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import '../Provider/quiz_provider.dart';
import '../common/common_app_bar/common_app_bar.dart';

class QuizCompletedScreen extends StatefulWidget {
  const QuizCompletedScreen({super.key});

  @override
  State<QuizCompletedScreen> createState() => _QuizCompletedScreenState();
}

class _QuizCompletedScreenState extends State<QuizCompletedScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 4));

    // Process rewards as soon as the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final quizProvider = Provider.of<QuizProvider>(context, listen: false);
      final wallet = Provider.of<WalletProvider>(context, listen: false);

      final earned = quizProvider.score * 10;
      if (earned > 0) {
        wallet.addBalance(earned);
        _confettiController.play();
      }
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuizProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CommonAppBar(
          title: "Quiz Result",
          subtitle: "PERFORMANCE REPORT",
          showBackButton: false),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BanerAdsScreen(), // Double Stack: Banner
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const BanerAdsScreen(), // Top Banner Ad
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Score Result (Premium Neumorphic Card)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 45),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF282828), Color(0xFF1A1A1A)],
                          ),
                          borderRadius: BorderRadius.circular(36),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.04),
                            width: 0.35,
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
                        ),
                        child: Column(
                          children: [
                            // Trophy / Achievement Badge
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: const Color(0xFF181818),
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFFC9A200)
                                        .withOpacity(0.2),
                                    width: 1.5),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.4),
                                    blurRadius: 15,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.emoji_events_rounded,
                                  color: Color(0xFFC9A200),
                                  size: 52,
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),

                            Text(
                              "MISSION ACCOMPLISHED".toUpperCase(),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.0,
                                color: AppColors.white.withOpacity(0.3),
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(height: 12),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  "${provider.score}",
                                  style: const TextStyle(
                                    fontSize: 64,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.white,
                                    height: 1,
                                    fontFamily: 'Inter',
                                    letterSpacing: -2.0,
                                  ),
                                ),
                                Text(
                                  " / ${provider.questions.length}",
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF404040),
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 35),

                            // Reward HUD (Silver/Gold Neumorphic)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 22, vertical: 18),
                              decoration: BoxDecoration(
                                color: const Color(0xFF161616),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: const Color(0xFFC9A200)
                                        .withOpacity(0.15),
                                    width: 0.8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.stars_rounded,
                                      color: Color(0xFFC9A200), size: 24),
                                  const SizedBox(width: 14),
                                  Text(
                                    "+${provider.score * 10} RBX EARNED",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.8,
                                      color: AppColors.white,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 50),

                      // Back to Home Action
                      GestureDetector(
                        onTap: () {
                          provider.resetQuiz();
                          pushAndRemoveUntilWithAnimation(
                              context, const HomeScreen());
                        },
                        child: Container(
                          width: double.infinity,
                          height: 64,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
                            ),
                            borderRadius: BorderRadius.circular(22),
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
                          child: const Center(
                            child: Text(
                              "DISMISS REPORT",
                              style: TextStyle(
                                fontFamily: "Inter",
                                color: AppColors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const NativeAdsScreen(), // Inline Native Ad
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Confetti Position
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
              numberOfParticles: 45,
              maxBlastForce: 25,
            ),
          ),
        ],
      ),
    );
  }
}
