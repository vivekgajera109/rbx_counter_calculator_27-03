import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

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
    // Premium Themes
    const Color goldMain = Color(0xFFC9A200);
    const Color silverMain = Color(0xFFE5E7EB);
    final Color themeColor = success ? goldMain : silverMain;

    showGeneralDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.85),
      barrierDismissible: false,
      barrierLabel: 'ProperDialog',
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, anim1, anim2) => const SizedBox(),
      transitionBuilder: (context, anim1, anim2, child) {
        final scale = Tween<double>(begin: 0.92, end: 1.0).animate(CurvedAnimation(
          parent: anim1,
          curve: Curves.easeOutBack,
        ));

        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: ScaleTransition(
            scale: scale,
            child: FadeTransition(
              opacity: anim1,
              child: AlertDialog(
                backgroundColor: Colors.transparent,
                contentPadding: EdgeInsets.zero,
                insetPadding: const EdgeInsets.symmetric(horizontal: 24),
                content: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF282828), Color(0xFF1A1A1A)],
                    ),
                    borderRadius: BorderRadius.circular(36),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                      width: 0.35,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.6),
                        offset: const Offset(15, 15),
                        blurRadius: 35,
                      ),
                      BoxShadow(
                        color: Colors.white.withOpacity(0.01),
                        offset: const Offset(-10, -10),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 40),
                      
                      // Icon/Lottie Cradle (Neumorphic Inset)
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: const Color(0xFF181818),
                          shape: BoxShape.circle,
                          border: Border.all(color: themeColor.withOpacity(0.12), width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: Center(
                          child: (lottieAsset != null && success)
                              ? Lottie.asset(
                                  lottieAsset,
                                  repeat: true,
                                  width: 80,
                                )
                              : Icon(
                                  success ? Icons.auto_awesome_rounded : Icons.info_outline_rounded,
                                  color: themeColor,
                                  size: 56,
                                ),
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Typography Header
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          title.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2.0,
                            fontFamily: "Inter",
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 14),
                      
                      // Body Message
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.6,
                            fontFamily: "Inter",
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 44),
                      
                      // Premium Action Button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32).copyWith(top: 0),
                        child: GestureDetector(
                          onTap: onButtonPressed ?? () => Navigator.pop(context),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: success 
                                    ? goldMain.withOpacity(0.3) 
                                    : Colors.white.withOpacity(0.04),
                                width: 0.35,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.5),
                                  offset: const Offset(8, 8),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                buttonText.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 2.0,
                                  fontFamily: "Inter",
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
