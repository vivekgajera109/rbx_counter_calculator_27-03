// ignore_for_file: dead_code
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
          [const Color(0xFF14210D), const Color(0xFF2A421A)],
          [const Color(0xFF3B1818), const Color(0xFF5A1D1D)],
          [const Color(0xFF0D2531), const Color(0xFF1A455A)],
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
                        // Lottie Wrapper - Clean Cyber Glow
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 40),
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.background.withOpacity(0.8),
                            border: Border.all(
                              color: AppColors.neonBlue,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.neonBlue.withOpacity(0.4),
                                blurRadius: 40,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: SizedBox(
                            height: 240,
                            width: 240,
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: SvgPicture.asset(
                                page.imageAsset,
                                fit: BoxFit.contain,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.neonBlue,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 60),

                        // Title Board - Sharp Minimal Card
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 32),
                          padding: const EdgeInsets.symmetric(
                              vertical: 32, horizontal: 32),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.surfaceLight,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.black.withOpacity(0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                page.title.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                  color: AppColors.white,
                                  height: 1.2,
                                  fontFamily: "Inter",
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                page.subtitle,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.subTextColor,
                                  height: 1.5,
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
                                  ? AppColors.neonGreen
                                  : AppColors.white.withOpacity(0.2),
                              boxShadow: onboardingProvider.currentPage == index
                                  ? [
                                      BoxShadow(
                                        color: AppColors.neonGreen
                                            .withOpacity(0.5),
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                        width: MediaQuery.of(context).size.width / 1.2,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.greenGradient,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonGreen.withOpacity(0.3),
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
                              textAlign: TextAlign.center,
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
