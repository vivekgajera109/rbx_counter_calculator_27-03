// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Consumer<OnboardingProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              // ── PageView ───────────────────────────────────────────
              PageView.builder(
                controller: provider.pageController,
                itemCount: provider.pages.length,
                onPageChanged: (index) async {
                  provider.updateCurrentPage(index);
                  // Trigger ad check on page change for monetization
                  await checkAdsAndOpenUrl(context);
                },
                itemBuilder: (context, index) {
                  return _OnboardingCard(page: provider.pages[index]);
                },
              ),

              // ── Animated dot indicators ────────────────────────────
              Positioned(
                bottom: 160,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    provider.pages.length,
                    (index) => _DotIndicator(
                      isActive: provider.currentPage == index,
                    ),
                  ),
                ),
              ),

              // ── Bottom action button (Neumorphic Action) ───────────
              Positioned(
                bottom: 60,
                left: 0,
                right: 0,
                child: Center(
                  child: _PremiumActionButton(
                    label: provider.currentPage == provider.pages.length - 1
                        ? 'GET STARTED'
                        : 'NEXT STEP',
                    onTap: () async {
                      await checkAdsAndOpenUrl(context);
                      if (provider.currentPage == provider.pages.length - 1) {
                        await provider.completeOnboarding();
                        pushAndRemoveUntilWithAnimation(
                            context, const HomeScreen());
                      } else {
                        provider.pageController.nextPage(
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeInOutCubic,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  final OnboardingPage page;

  const _OnboardingCard({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Premium Neumorphic Icon Container
          Container(
            width: 240,
            height: 240,
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.04),
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  offset: const Offset(15, 15),
                  blurRadius: 30,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.015),
                  offset: const Offset(-8, -8),
                  blurRadius: 20,
                ),
              ],
            ),
            child: SvgPicture.asset(
              page.imageAsset,
              fit: BoxFit.contain,
              colorFilter: const ColorFilter.mode(
                Color(0xFFC9A200),
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 60),

          // Content Card (Glass-Neumorphic)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 30),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF242424).withOpacity(0.8),
                  const Color(0xFF1F1F1F).withOpacity(0.9),
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withOpacity(0.05),
                width: 0.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  offset: const Offset(10, 10),
                  blurRadius: 25,
                ),
              ],
            ),
            child: Column(
              children: [
                // Minimal Accent Line
                Container(
                  width: 40,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFFC9A200),
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFC9A200).withOpacity(0.3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  page.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                    color: AppColors.white,
                    fontFamily: "Inter",
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  page.subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white.withOpacity(0.45),
                    height: 1.6,
                    fontFamily: "Inter",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100), // Space for button/indicators
        ],
      ),
    );
  }
}

class _PremiumActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _PremiumActionButton({required this.label, required this.onTap});

  @override
  State<_PremiumActionButton> createState() => _PremiumActionButtonState();
}

class _PremiumActionButtonState extends State<_PremiumActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.95)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFD4AF37), Color(0xFFC9A200)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.12),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFC9A200).withOpacity(0.35),
                blurRadius: 20,
                offset: const Offset(0, 10),
                spreadRadius: -2,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  letterSpacing: 2.2,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: AppColors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _DotIndicator extends StatelessWidget {
  final bool isActive;

  const _DotIndicator({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: isActive ? 35 : 12,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFC9A200) : const Color(0xFF333333),
        borderRadius: BorderRadius.circular(10),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: const Color(0xFFC9A200).withOpacity(0.4),
                  blurRadius: 8,
                )
              ]
            : [],
      ),
    );
  }
}
