// ignore_for_file: use_build_context_synchronously

import 'dart:math' as math;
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

  // Animation Controllers
  late AnimationController _mainController;
  late AnimationController _glowController;
  late AnimationController _rotationController;

  // Main Animations
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _contentOpacity;

  // Dynamic Loading Text
  final List<String> _loadingMessages = [
    "INITIALIZING ENGINE...",
    "OPTIMIZING DATABASE...",
    "CALIBRATING MODULES...",
    "READY TO LAUNCH"
  ];
  int _currentMessageIndex = 0;

  @override
  void initState() {
    super.initState();

    // Main Entry Animation
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    );

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
          tween: Tween(begin: 0.0, end: 1.1)
              .chain(CurveTween(curve: Curves.easeOutBack)),
          weight: 40),
      TweenSequenceItem(
          tween: Tween(begin: 1.1, end: 1.0)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 60),
    ]).animate(_mainController);

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _mainController,
          curve: const Interval(0.0, 0.3, curve: Curves.easeIn)),
    );

    _contentOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _mainController,
          curve: const Interval(0.4, 0.6, curve: Curves.easeIn)),
    );

    // Continuous Glow Animation
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    // Subtle Rotation
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _mainController.forward();
    _startLoadingTextCycle();
    _startSplash();
  }

  void _startLoadingTextCycle() async {
    for (int i = 0; i < _loadingMessages.length - 1; i++) {
      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) {
        setState(() {
          _currentMessageIndex = i + 1;
        });
      }
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    _glowController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _startSplash() async {
    await Future.delayed(const Duration(seconds: 4));

    if (!mounted || _navigated) return;
    _navigated = true;

    final onboardingDone = await OnboardingProvider.isOnboardingCompleted();
    await checkAdsAndOpenUrl(context);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 1000),
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: onboardingDone ? const HomeScreen() : const OnboardingScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Premium Mesh Background
          const _MeshGradientBackground(),

          // 2. Dynamic Particle Orbitals
          _OrbitalParticles(rotationController: _rotationController),

          // 3. Main Center Content
          Center(
            child: AnimatedBuilder(
              animation: _mainController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _logoOpacity,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo Container with Glassmorphism and Glow
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Glow Effect
                            AnimatedBuilder(
                              animation: _glowController,
                              builder: (context, child) {
                                return Container(
                                  width: 180,
                                  height: 180,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.neonBlue.withOpacity(
                                            0.2 * _glowController.value),
                                        blurRadius:
                                            40 + (20 * _glowController.value),
                                        spreadRadius:
                                            10 + (10 * _glowController.value),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),

                            // Glass Frame
                            Container(
                              width: 160,
                              height: 160,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.05),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.1),
                                  width: 1.5,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/icons/app_logo.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 40),

                        // Title with Shimmer Text
                        FadeTransition(
                          opacity: _contentOpacity,
                          child: const _ShimmerText(
                            text: "RBX COUNTER",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 8.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 4. Bottom HUD
          Positioned(
            bottom: 60,
            left: 40,
            right: 40,
            child: FadeTransition(
              opacity: _contentOpacity,
              child: Column(
                children: [
                  // Minimal Progress Bar
                  const _PremiumProgressBar(),

                  const SizedBox(height: 20),

                  // Sequential Status Text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: Text(
                      _loadingMessages[_currentMessageIndex],
                      key: ValueKey(_loadingMessages[_currentMessageIndex]),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Custom Components ---

class _MeshGradientBackground extends StatelessWidget {
  const _MeshGradientBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.5, -0.6),
          radius: 1.2,
          colors: [
            Color(0xFF1A1A1A),
            Color(0xFF000000),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.neonBlue.withOpacity(0.05),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrbitalParticles extends StatelessWidget {
  final AnimationController rotationController;
  const _OrbitalParticles({required this.rotationController});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: rotationController,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlePainter(rotationController.value),
        );
      },
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final double progress;
  _ParticlePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.15);
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < 40; i++) {
      double angle = (i * 137.5 + progress * 360) * (math.pi / 180);
      double radius = (i * 8.0) % (size.width * 0.8);
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      double sizeFactor = (1.0 - (radius / (size.width * 0.8))).clamp(0.1, 1.0);
      canvas.drawCircle(Offset(x, y), 1.2 * sizeFactor, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _PremiumProgressBar extends StatelessWidget {
  const _PremiumProgressBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(seconds: 4),
                builder: (context, value, child) {
                  return Container(
                    width: constraints.maxWidth * value,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.neonBlue.withOpacity(0.1),
                          AppColors.neonBlue,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonBlue.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ShimmerText extends StatefulWidget {
  final String text;
  final TextStyle style;
  const _ShimmerText({required this.text, required this.style});

  @override
  State<_ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<_ShimmerText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [
                _controller.value - 0.3,
                _controller.value,
                _controller.value + 0.3,
              ],
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white,
                Colors.white.withOpacity(0.2),
              ],
            ).createShader(bounds);
          },
          child: Text(widget.text, style: widget.style),
        );
      },
    );
  }
}
