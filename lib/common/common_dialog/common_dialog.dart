import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rbx_counter/constants/app_colors.dart';

class CommonDialog {
  static void show(
    BuildContext context, {
    required bool success,
    required String title,
    required String message,
    required String buttonText,
    String? lottieAsset,
    VoidCallback? onButtonPressed,
  }) {
    showGeneralDialog(
      context: context,
      barrierColor: AppColors.background.withOpacity(0.9), // Deep immersive background
      barrierDismissible: false,
      barrierLabel: 'Dialog',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final tween = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(
          parent: anim1,
          curve: Curves.elasticOut,
        ));
        
        final colorMain = success ? AppColors.neonGreen : AppColors.neonPurple;
        final colorSecondary = success ? const Color(0xFF16A34A) : AppColors.neonPink;

        return ScaleTransition(
          scale: tween,
          child: FadeTransition(
            opacity: anim1,
            child: AlertDialog(
              backgroundColor: Colors.transparent,
              contentPadding: EdgeInsets.zero,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              content: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorMain.withOpacity(0.15),
                      const Color(0xFF0F172A),
                      AppColors.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                    color: colorMain.withOpacity(0.4),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorMain.withOpacity(0.2),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                    BoxShadow(
                      color: colorSecondary.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    // Grid background for texture
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.05,
                        child: GridPaper(
                          color: colorMain,
                          divisions: 1,
                          subdivisions: 1,
                        ),
                      ),
                    ),
                    
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 30),
                        
                        // Lottie / Icon display
                        Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colorMain.withOpacity(0.1),
                            boxShadow: [
                              BoxShadow(
                                color: colorMain.withOpacity(0.3),
                                blurRadius: 40,
                              ),
                            ],
                          ),
                          child: (lottieAsset != null && success)
                              ? Lottie.asset(
                                  lottieAsset,
                                  repeat: true,
                                )
                              : Icon(
                                  success ? Icons.emoji_events_rounded : Icons.sentiment_dissatisfied_rounded,
                                  color: colorMain,
                                  size: 60,
                                ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Text Content
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            title.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.0,
                              fontFamily: "Inter",
                              shadows: [
                                Shadow(
                                  color: colorMain,
                                  blurRadius: 15,
                                )
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.subTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Action Button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24).copyWith(top: 0),
                          child: GestureDetector(
                            onTap: onButtonPressed ?? () => Navigator.pop(context),
                            child: Container(
                              width: double.infinity,
                              height: 58,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: success
                                      ? [colorMain, colorSecondary]
                                      : [colorMain, AppColors.neonPurple],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorMain.withOpacity(0.4),
                                    blurRadius: 20,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  buttonText.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.white,
                                    letterSpacing: 2.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
