// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import '../Provider/quiz_provider.dart';
import '../common/common_app_bar/common_app_bar.dart';

class QuizCompletedScreen extends StatefulWidget {
  const QuizCompletedScreen({super.key});

  @override
  State<QuizCompletedScreen> createState() => _QuizCompletedScreenState();
}

class _QuizCompletedScreenState extends State<QuizCompletedScreen> {
  int totalReward = 0;

  @override
  void initState() {
    super.initState();
    _loadReward();
  }

  Future<void> _loadReward() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      totalReward = prefs.getInt("reward") ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuizProvider>(context, listen: false);

    return Scaffold(
      appBar: CommonAppBar(title: "Congratulations!"),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Score Result Custom HUD Card 
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.neonBlue.withOpacity(0.12),
                    const Color(0xFF132F4C),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: AppColors.neonBlue.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neonBlue.withOpacity(0.15),
                    blurRadius: 40,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                   // Avatar/Trophy badge
                   Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: AppColors.neonBlue.withOpacity(0.1),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.neonBlue.withOpacity(0.5), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonBlue.withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.verified_rounded,
                        color: AppColors.neonBlue,
                        size: 50,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    "QUIZ CLEARED",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      color: AppColors.neonBlue.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        "${provider.score}",
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.w800,
                          color: AppColors.white,
                          height: 1,
                        ),
                      ),
                      Text(
                        " / ${provider.questions.length}",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.subTextColor,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),

                  // Reward badge
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.neonGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.neonGreen.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add_circle, color: AppColors.neonGreen, size: 24),
                        const SizedBox(width: 10),
                        Text(
                          "${provider.score * 10} RBX EARNED",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            color: AppColors.neonGreen,
                          ),
                        ),
                     ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 48),
            
            // Go home button
            GestureDetector(
                onTap: () {
                  provider.resetQuiz();
                  pushAndRemoveUntilWithAnimation(context, const HomeScreen());
                },
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.neonBlue.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "BACK TO HOME",
                      style: TextStyle(
                        fontFamily: "Inter",
                        color: AppColors.neonBlue,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
