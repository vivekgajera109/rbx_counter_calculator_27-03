// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:rbx_counter/screen/onboarding_screen.dart';
import 'package:rbx_counter/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  bool _navigated = false;
  late AnimationController _pulseController;
  late AnimationController _shimmerController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    // Logo Breathing 
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine),
    );

    _glowAnimation = Tween<double>(begin: 40.0, end: 100.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine),
    );

    // Shimmer Effect 
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();

    _shimmerAnimation = Tween<double>(begin: -1.5, end: 1.5).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );

    _startSplash();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  Future<void> _startSplash() async {
    await Future.delayed(const Duration(seconds: 4)); // 4 Sec cinematic hold

    if (!mounted || _navigated) return;
    _navigated = true;

    final onboardingDone = await OnboardingProvider.isOnboardingCompleted();
    await checkAdsAndOpenUrl(context);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 1200),
        pageBuilder: (context, animation, secondaryAnimation) =>
            FadeTransition(
          opacity: animation,
          child: onboardingDone ? const HomeScreen() : const OnboardingScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color premiumGold = AppColors.neonBlue;
    
    return Scaffold(
      backgroundColor: Colors.black, // Pure black for cinematic depth
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Cinematic Atmosphere (Stardust & Glow)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.5,
                  colors: [
                    const Color(0xFF1A1A1A),
                    Colors.black,
                  ],
                ),
              ),
            ),
          ),
          
          // Floating Stardust Particles
          Positioned.fill(
            child: _StardustBackground(
              progress: _pulseController.value,
              color: Colors.white,
            ),
          ),

          // 2. Logo with Heroic Shimmer 
          Center(
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: premiumGold.withOpacity(0.08),
                          blurRadius: _glowAnimation.value,
                          spreadRadius: _glowAnimation.value / 4,
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          offset: const Offset(20, 20),
                          blurRadius: 40,
                        ),
                      ],
                    ),
                    child: AnimatedBuilder(
                      animation: _shimmerController,
                      builder: (context, child) {
                        return ShaderMask(
                          shaderCallback: (bounds) {
                            return LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              stops: [
                                _shimmerAnimation.value - 0.2,
                                _shimmerAnimation.value,
                                _shimmerAnimation.value + 0.2,
                              ],
                              colors: [
                                Colors.white.withOpacity(0.0),
                                Colors.white.withOpacity(0.6),
                                Colors.white.withOpacity(0.0),
                              ],
                            ).createShader(bounds);
                          },
                          blendMode: BlendMode.srcOver,
                          child: Container(
                            width: 220,
                            height: 220,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                                width: 0.5,
                              ),
                              image: const DecorationImage(
                                image: AssetImage('assets/icons/app_logo.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          // 3. Elegant Loading HUD 
          Positioned(
            bottom: 100,
            left: 50,
            right: 50,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Glowing Progress Bar
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 1.5,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1.0),
                      duration: const Duration(seconds: 4),
                      builder: (context, value, _) => FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: value,
                        child: Container(
                          height: 1.5,
                          decoration: BoxDecoration(
                            color: premiumGold,
                            boxShadow: [
                              BoxShadow(
                                color: premiumGold.withOpacity(0.8),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                   "INTEL ENGINE ACTIVATED",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.3),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 4.0,
                    fontFamily: "Inter",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Cinematic Stardust Background
class _StardustBackground extends StatelessWidget {
  final double progress;
  final Color color;

  const _StardustBackground({required this.progress, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _StardustPainter(progress: progress, color: color),
    );
  }
}

class _StardustPainter extends CustomPainter {
  final double progress;
  final Color color;

  _StardustPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withOpacity(0.12);
    
    // Consistent "Dust" movement
    for (int i = 0; i < 30; i++) {
       double x = (i * 123.456) % size.width;
       double y = (i * 789.012 - (progress * 50)) % size.height;
       canvas.drawCircle(Offset(x, y), 0.8, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
