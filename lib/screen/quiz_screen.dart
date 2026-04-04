// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/quiz_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import '../common/common_app_bar/common_app_bar.dart';
import 'quiz_completed_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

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
            title: "Quiz Time", subtitle: "INTEL ENGINE", showBackButton: true),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BanerAdsScreen(), // Double Stack: Banner
          ],
        ),
        body: Consumer<QuizProvider>(
          builder: (context, provider, child) {
            if (provider.isCompleted) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                navigateWithAnimation(context, const QuizCompletedScreen());
              });
            }

            final currentQuestion = provider.questions[provider.currentIndex];

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const BanerAdsScreen(), // Top Banner Ad
                  const SizedBox(height: 20),

                  // Progress Header HUD (Neumorphic Style)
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
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "CURRENT PROGRESS".toUpperCase(),
                                style: TextStyle(
                                  color: AppColors.white.withOpacity(0.35),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.0,
                                  fontFamily: 'Inter',
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Question ${provider.currentIndex + 1} of ${provider.questions.length}"
                                    .toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.2,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                          // Circular progress representation
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF181818),
                              border: Border.all(
                                  color:
                                      const Color(0xFFC9A200).withOpacity(0.3),
                                  width: 2),
                            ),
                            child: Center(
                              child: Text(
                                "${((provider.currentIndex + 1) / provider.questions.length * 100).toInt()}%",
                                style: const TextStyle(
                                  color: Color(0xFFC9A200),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        // Massive Question Card (Proper Premium)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 45),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF282828), Color(0xFF1A1A1A)],
                            ),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.04),
                              width: 0.35,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                offset: const Offset(10, 10),
                                blurRadius: 30,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF181818),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: const Color(0xFFC9A200)
                                          .withOpacity(0.2),
                                      width: 0.8),
                                ),
                                child: const Text(
                                  "CHALLENGE",
                                  style: TextStyle(
                                    color: Color(0xFFC9A200),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 2.0,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 25),
                              Text(
                                currentQuestion.question,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                  height: 1.4,
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Answer Options (Modern Neumorphic)
                        ...currentQuestion.options.map(
                          (option) {
                            bool isCorrectOption =
                                option == currentQuestion.correctAnswer;
                            bool isSelectedOption =
                                option == provider.selectedOption;
                            bool hasResponded = provider.selectedOption != null;

                            Color edgeColor = Colors.white.withOpacity(0.04);
                            Color tileColor = const Color(0xFF1E1E1E);
                            Color textColor = AppColors.white.withOpacity(0.5);
                            IconData trailingIcon = Icons.circle_outlined;
                            Color iconColor = Colors.white.withOpacity(0.1);

                            if (hasResponded) {
                              if (isCorrectOption) {
                                edgeColor =
                                    const Color(0xFF22C55E).withOpacity(0.5);
                                tileColor = const Color(0xFF1A2E22);
                                textColor = AppColors.white;
                                trailingIcon = Icons.check_circle_rounded;
                                iconColor = const Color(0xFF22C55E);
                              } else if (isSelectedOption) {
                                edgeColor =
                                    const Color(0xFFEF4444).withOpacity(0.5);
                                tileColor = const Color(0xFF2E1A1A);
                                textColor = AppColors.white;
                                trailingIcon = Icons.cancel_rounded;
                                iconColor = const Color(0xFFEF4444);
                              }
                            }

                            return GestureDetector(
                              onTap: provider.selectedOption == null
                                  ? () {
                                      provider.answerQuestion(option);
                                    }
                                  : null,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 22, vertical: 20),
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: tileColor,
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color: edgeColor,
                                    width: hasResponded &&
                                            (isCorrectOption ||
                                                isSelectedOption)
                                        ? 1.5
                                        : 0.6,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      offset: const Offset(5, 5),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        option.toUpperCase(),
                                        style: TextStyle(
                                          color: textColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ),
                                    Icon(trailingIcon,
                                        color: iconColor, size: 22),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
