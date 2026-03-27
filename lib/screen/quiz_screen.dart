// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/quiz_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import '../common/common_app_bar/common_app_bar.dart';
import 'quiz_completed_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: "Quiz Time",
        showBackButton: true,
      ),
      bottomNavigationBar: NativeAdsScreen(),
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
                const SizedBox(height: 16),
                
                // Progress Header HUD
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.neonBlue.withOpacity(0.12),
                          const Color(0xFF132F4C),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.neonBlue.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Question ${provider.currentIndex + 1} of ${provider.questions.length}",
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        // Circular progress representation
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.neonBlue.withOpacity(0.3), width: 3),
                          ),
                          child: Center(
                            child: Text(
                               "${((provider.currentIndex + 1) / provider.questions.length * 100).toInt()}%",
                               style: const TextStyle(
                                 color: AppColors.neonBlue,
                                 fontSize: 10,
                                 fontWeight: FontWeight.bold,
                               ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      // Massive Question Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: AppColors.neonPurple.withOpacity(0.2),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonPurple.withOpacity(0.08),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.neonPurple.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                "CHALLENGE",
                                style: TextStyle(
                                  color: AppColors.neonPurple,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              currentQuestion.question,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Answer Toggles
                      ...currentQuestion.options.map(
                        (option) {
                          bool isCorrectOption = option == currentQuestion.correctAnswer;
                          bool isSelectedOption = option == provider.selectedOption;
                          bool hasResponded = provider.selectedOption != null;

                          Color borderColor = AppColors.surfaceLight.withOpacity(0.3);
                          Color bgColor = AppColors.surface.withOpacity(0.5);
                          Color textColor = AppColors.subTextColor;
                          IconData trailingIcon = Icons.radio_button_unchecked_rounded;
                          Color iconColor = AppColors.subTextColor.withOpacity(0.5);

                          if (hasResponded) {
                            if (isCorrectOption) {
                              borderColor = AppColors.neonGreen;
                              bgColor = AppColors.neonGreen.withOpacity(0.12);
                              textColor = AppColors.white;
                              trailingIcon = Icons.check_circle_rounded;
                              iconColor = AppColors.neonGreen;
                            } else if (isSelectedOption) {
                              borderColor = AppColors.neonPink;
                              bgColor = AppColors.neonPink.withOpacity(0.12);
                              textColor = AppColors.white;
                              trailingIcon = Icons.cancel_rounded;
                              iconColor = AppColors.neonPink;
                            }
                          }

                          return GestureDetector(
                            onTap: provider.selectedOption == null
                                ? () {
                                    provider.answerQuestion(option);
                                  }
                                : null,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: borderColor,
                                  width: hasResponded && (isCorrectOption || isSelectedOption) ? 2 : 1.5,
                                ),
                                boxShadow: hasResponded && (isCorrectOption || isSelectedOption) 
                                  ? [BoxShadow(color: borderColor.withOpacity(0.15), blurRadius: 15)]
                                  : [],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      option,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Icon(trailingIcon, color: iconColor, size: 24),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
