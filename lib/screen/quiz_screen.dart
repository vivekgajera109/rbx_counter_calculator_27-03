// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/quiz_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_style.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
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
                height20,
                // Question progress
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.neonBlue.withOpacity(0.15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Question ${provider.currentIndex + 1}/${provider.questions.length}",
                          style: const TextStyle(
                            color: AppColors.neonBlue,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        // Progress bar
                        SizedBox(
                          width: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: (provider.currentIndex + 1) /
                                  provider.questions.length,
                              backgroundColor:
                                  AppColors.surfaceLight.withOpacity(0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.neonBlue),
                              minHeight: 6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                height20,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Column(
                    children: [
                      // Question card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.neonPurple.withOpacity(0.15),
                          ),
                        ),
                        child: Text(
                          currentQuestion.question,
                          style:
                              AppTextStyle.semiBold20.copyWith(fontSize: 19),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Options
                      ...currentQuestion.options.map(
                        (option) {
                          Color borderColor = Colors.transparent;
                          Color bgColor = AppColors.surface.withOpacity(0.7);
                          Color textColor = AppColors.white;

                          if (provider.selectedOption != null) {
                            if (option == currentQuestion.correctAnswer) {
                              borderColor = AppColors.neonGreen;
                              bgColor =
                                  AppColors.neonGreen.withOpacity(0.1);
                              textColor = AppColors.neonGreen;
                            } else if (option == provider.selectedOption) {
                              borderColor = AppColors.neonPink;
                              bgColor =
                                  AppColors.neonPink.withOpacity(0.1);
                              textColor = AppColors.neonPink;
                            }
                          }

                          return GestureDetector(
                            onTap: provider.selectedOption == null
                                ? () {
                                    provider.answerQuestion(option);
                                  }
                                : null,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              margin:
                                  const EdgeInsets.symmetric(vertical: 5),
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: borderColor == Colors.transparent
                                      ? AppColors.surfaceLight
                                          .withOpacity(0.4)
                                      : borderColor,
                                  width: borderColor == Colors.transparent
                                      ? 1
                                      : 2,
                                ),
                              ),
                              child: Text(
                                option,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Inter",
                                ),
                                textAlign: TextAlign.center,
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
