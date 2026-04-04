import 'package:flutter/material.dart';
// import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rbx_counter/constants/app_colors.dart';

class OnboardingProvider extends ChangeNotifier {
  final PageController pageController = PageController();

  int currentPage = 0;

  final pages = [
    OnboardingPage(
      title: "Welcome to RBX Counter",
      subtitle: "Track your RBX rewards and spin the wheel for exciting prizes!",
      imageAsset: "assets/icons/spin_wheel.svg",
      bgColor: AppColors.primary,
    ),
    OnboardingPage(
      title: "Scratch & Win",
      subtitle: "Scratch cards to win coins and grow your RBX wallet.",
      imageAsset: "assets/icons/scratch_card.svg",
      bgColor: AppColors.secondary,
    ),
    OnboardingPage(
      title: "Stay Updated",
      subtitle: "Get the latest rewards, memes, and offers directly on your app.",
      imageAsset: "assets/icons/tips_tricks.svg",
      bgColor: Color(0xFFFFE29A),
    ),
    OnboardingPage(
      title: "Earn Trophies",
      subtitle: "Compete with friends and collect trophies as you progress.",
      imageAsset: "assets/icons/play_game.svg",
      bgColor: Color(0xFF4CAF50),
    ),
    OnboardingPage(
      title: "Don't Give Up!",
      subtitle: "Ran out of spins? Come back daily for more chances to win.",
      imageAsset: "assets/icons/rate_us.svg",
      bgColor: Color(0xFFF44336),
    ),
    OnboardingPage(
      title: "Daily Rewards",
      subtitle: "Claim your special daily bonuses and maximize your RBX.",
      imageAsset: "assets/icons/share_app.svg",
      bgColor: Color(0xFF00bcd4),
    ),
  ];

  void updateCurrentPage(int page) {
    currentPage = page;
    notifyListeners();
  }

  /// MARK: completeOnboarding
  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
  }

  /// Check if onboarding is completed
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding_done') ?? false;
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final String title;
  final String subtitle;
  final String imageAsset;
  final Color bgColor;

  OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.bgColor,
  });
}
