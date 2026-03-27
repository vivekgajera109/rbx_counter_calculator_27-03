// ignore_for_file: dead_code

import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, onboardingProvider, child) {
        final List<List<Color>> pageGradients = [
          [const Color(0xFF0F172A), const Color(0xFF1E3A5F)],
          [const Color(0xFF1A1040), const Color(0xFF2D1B69)],
          [const Color(0xFF0F2027), const Color(0xFF19323C)],
        ];

        return Scaffold(
          body: Stack(
            children: [
              LiquidSwipe(
                pages: onboardingProvider.pages.asMap().entries.map((entry) {
                  final index = entry.key;
                  final page = entry.value;
                  final gradientColors =
                      pageGradients[index.clamp(0, pageGradients.length - 1)];

                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientColors,
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Lottie Wrapper with Glow
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 40),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surface.withOpacity(0.3),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.white.withOpacity(0.1),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.neonBlue.withOpacity(0.1),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: SizedBox(
                            height: 280,
                            width: 280,
                            child: Lottie.asset(
                              page.lottieAsset,
                              fit: BoxFit.contain,
                              repeat: true,
                            ),
                          ),
                        ),

                        const SizedBox(height: 50),

                        // Title Board
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 24),
                          padding: const EdgeInsets.symmetric(
                              vertical: 24, horizontal: 20),
                          decoration: BoxDecoration(
                            color: AppColors.surface.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.neonBlue.withOpacity(0.15),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                page.title.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                  color: AppColors.white,
                                  fontFamily: "Inter",
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                page.subtitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.subTextColor,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(
                            height: 100), // padding for bottom controls
                      ],
                    ),
                  );
                }).toList(),
                enableLoop: false,
                positionSlideIcon: 0.5,
                liquidController: onboardingProvider.controller,
                onPageChangeCallback: (index) {
                  onboardingProvider.updateCurrentPage(index);
                },
                slideIconWidget: onboardingProvider.currentPage ==
                        onboardingProvider.pages.length - 1
                    ? null
                    : Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: AppColors.white, size: 16),
                      ),
              ),

              // Progress Bar Indicators
              Positioned(
                bottom: 110,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingProvider.pages.length,
                    (index) => true
                        ? AnimatedContainer(
                            // To remove unused var warning internally
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: onboardingProvider.currentPage == index
                                ? 32
                                : 10,
                            height: 6,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: onboardingProvider.currentPage == index
                                  ? AppColors.neonBlue
                                  : AppColors.white.withOpacity(0.2),
                              boxShadow: onboardingProvider.currentPage == index
                                  ? [
                                      BoxShadow(
                                        color:
                                            AppColors.neonBlue.withOpacity(0.5),
                                        blurRadius: 8,
                                      )
                                    ]
                                  : [],
                            ),
                          )
                        : SizedBox(),
                  ),
                ),
              ),

              // Bottom Action Controls
              Positioned(
                bottom: 40,
                left: 30,
                right: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Skip text button
                    GestureDetector(
                      onTap: () async {
                        await onboardingProvider.completeOnboarding();
                        pushAndRemoveUntilWithAnimation(
                            context, const HomeScreen());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        color: Colors.transparent,
                        child: Text(
                          "SKIP SYSTEM",
                          style: TextStyle(
                            color: AppColors.white.withOpacity(0.5),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),

                    // Next Action Button
                    GestureDetector(
                      onTap: () async {
                        if (onboardingProvider.currentPage ==
                            onboardingProvider.pages.length - 1) {
                          await onboardingProvider.completeOnboarding();
                          pushAndRemoveUntilWithAnimation(
                              context, const HomeScreen());
                        } else {
                          onboardingProvider.controller.animateToPage(
                            page: onboardingProvider.currentPage + 1,
                            duration: 700,
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.neonGradient,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonBlue.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Text(
                              onboardingProvider.currentPage ==
                                      onboardingProvider.pages.length - 1
                                  ? "LAUNCH"
                                  : "PROCEED",
                              style: const TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_ios_rounded,
                                color: AppColors.white, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
