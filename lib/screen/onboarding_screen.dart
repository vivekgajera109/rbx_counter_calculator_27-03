import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, onboardingProvider, child) {
        // Dark gradient color sets for each page
        final List<List<Color>> pageGradients = [
          [const Color(0xFF0F172A), const Color(0xFF1E3A5F)],
          [const Color(0xFF1A1040), const Color(0xFF2D1B69)],
          [const Color(0xFF0F2027), const Color(0xFF203A43)],
        ];

        return Scaffold(
          body: Stack(
            children: [
              LiquidSwipe(
                pages: onboardingProvider.pages.asMap().entries.map((entry) {
                  final index = entry.key;
                  final page = entry.value;
                  final gradientColors = pageGradients[
                      index.clamp(0, pageGradients.length - 1)];

                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientColors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 350,
                          width: double.infinity,
                          child: Lottie.asset(
                            page.lottieAsset,
                            fit: BoxFit.fill,
                            repeat: true,
                          ),
                        ),
                        height20,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            page.subtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.white.withOpacity(0.7),
                              height: 1.5,
                            ),
                          ),
                        ),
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
                    : const Icon(Icons.arrow_back_ios,
                        color: AppColors.white),
              ),
              // Page indicators
              Positioned(
                bottom: 100,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingProvider.pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: onboardingProvider.currentPage == index ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: onboardingProvider.currentPage == index
                            ? AppColors.neonBlue
                            : AppColors.white.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 40,
                left: 30,
                right: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () async {
                        await onboardingProvider.completeOnboarding();
                        pushAndRemoveUntilWithAnimation(
                            context, const HomeScreen());
                      },
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.6),
                          fontSize: 16,
                        ),
                      ),
                    ),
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
                            horizontal: 28, vertical: 14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.neonGradient,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neonBlue.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          onboardingProvider.currentPage ==
                                  onboardingProvider.pages.length - 1
                              ? "Get Started"
                              : "Next",
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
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
