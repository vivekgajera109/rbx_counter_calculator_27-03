// ignore_for_file: dead_code, use_build_context_synchronously
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/screen/home_screen.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';

// ─── Animated Page ─────────────────────────────────────────────────────────
class _AnimatedOnboardingPage extends StatefulWidget {
  final OnboardingPage page;
  final List<Color> gradientColors;
  final Color accentColor;

  const _AnimatedOnboardingPage({
    required this.page,
    required this.gradientColors,
    required this.accentColor,
  });

  @override
  State<_AnimatedOnboardingPage> createState() =>
      _AnimatedOnboardingPageState();
}

class _AnimatedOnboardingPageState extends State<_AnimatedOnboardingPage>
    with TickerProviderStateMixin {
  late AnimationController _entryCtrl;
  late AnimationController _pulseCtrl;
  late AnimationController _particleCtrl;

  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _scaleAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _particleAnim;

  @override
  void initState() {
    super.initState();

    // Entry animation
    _entryCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim =
        CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
            begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(
            CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOutCubic));
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
        CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOutBack));

    // Pulse glow animation
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    // Particle / star float animation
    _particleCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 6))
      ..repeat();
    _particleAnim = CurvedAnimation(
        parent: _particleCtrl, curve: Curves.linear);

    _entryCtrl.forward();
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _pulseCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: widget.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // ── Floating particles ──────────────────────────────────────
          AnimatedBuilder(
            animation: _particleAnim,
            builder: (_, __) => CustomPaint(
              painter: _ParticlePainter(
                  progress: _particleAnim.value,
                  color: widget.accentColor),
              size: MediaQuery.of(context).size,
            ),
          ),

          // ── Content ─────────────────────────────────────────────────
          FadeTransition(
            opacity: _fadeAnim,
            child: SlideTransition(
              position: _slideAnim,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon with pulsing glow
                  AnimatedBuilder(
                    animation: _pulseAnim,
                    builder: (_, child) => ScaleTransition(
                      scale: _scaleAnim,
                      child: Container(
                        margin:
                            const EdgeInsets.symmetric(horizontal: 40),
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.background.withOpacity(0.85),
                          border: Border.all(
                            color: widget.accentColor
                                .withOpacity(_pulseAnim.value),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.accentColor
                                  .withOpacity(_pulseAnim.value * 0.55),
                              blurRadius: 50,
                              spreadRadius: 8,
                            ),
                            BoxShadow(
                              color: widget.accentColor
                                  .withOpacity(_pulseAnim.value * 0.2),
                              blurRadius: 100,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                        child: SizedBox(
                          height: 220,
                          width: 220,
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: SvgPicture.asset(
                              widget.page.imageAsset,
                              fit: BoxFit.contain,
                              colorFilter: ColorFilter.mode(
                                widget.accentColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Text card
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: Container(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 28),
                      padding: const EdgeInsets.symmetric(
                          vertical: 30, horizontal: 28),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: widget.accentColor.withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withOpacity(0.4),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                          BoxShadow(
                            color: widget.accentColor.withOpacity(0.08),
                            blurRadius: 40,
                            spreadRadius: -4,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Accent line
                          Container(
                            width: 48,
                            height: 3,
                            margin:
                                const EdgeInsets.only(bottom: 18),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                widget.accentColor,
                                widget.accentColor
                                    .withOpacity(0.2),
                              ]),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          Text(
                            widget.page.title.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.4,
                              color: AppColors.white,
                              height: 1.2,
                              fontFamily: "Inter",
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.page.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.subTextColor,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Particle Painter ────────────────────────────────────────────────────────
class _ParticlePainter extends CustomPainter {
  final double progress;
  final Color color;
  static const int _count = 22;

  _ParticlePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(42);
    final paint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < _count; i++) {
      final baseX = rng.nextDouble() * size.width;
      final baseY = rng.nextDouble() * size.height;
      final speed = 0.3 + rng.nextDouble() * 0.7;
      final radius = 1.2 + rng.nextDouble() * 2.5;
      final phase = rng.nextDouble();

      final dy =
          ((progress * speed + phase) % 1.0) * size.height - size.height * 0.1;
      final dx =
          baseX + sin((progress * 2 * pi * speed) + phase * 10) * 18;

      paint.color = color.withOpacity(0.1 + rng.nextDouble() * 0.2);
      canvas.drawCircle(Offset(dx, baseY - dy + size.height), radius, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) =>
      old.progress != progress || old.color != color;
}

// ─── Animated Bottom Button ───────────────────────────────────────────────────
class _AnimatedButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color accentColor;

  const _AnimatedButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.accentColor,
  });

  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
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
          width: MediaQuery.of(context).size.width / 1.2,
          padding:
              const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                widget.accentColor,
                widget.accentColor.withOpacity(0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: widget.accentColor.withOpacity(0.4),
                blurRadius: 24,
                offset: const Offset(0, 8),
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
                  fontSize: 14,
                  letterSpacing: 2.0,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: AppColors.white, size: 15),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Main OnboardingScreen ────────────────────────────────────────────────────
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, onboardingProvider, child) {
        final List<List<Color>> pageGradients = [
          [const Color(0xFF070E1C), const Color(0xFF0F2040)],
          [const Color(0xFF0E0722), const Color(0xFF1E0F42)],
          [const Color(0xFF081318), const Color(0xFF0F2228)],
          [const Color(0xFF081008), const Color(0xFF122412)],
          [const Color(0xFF1C0808), const Color(0xFF3A1010)],
          [const Color(0xFF060E14), const Color(0xFF0A2230)],
        ];

        final List<Color> accentColors = [
          AppColors.neonBlue,
          AppColors.neonPurple,
          AppColors.neonBlue,
          AppColors.neonGreen,
          AppColors.neonPink,
          AppColors.neonBlue,
        ];

        final int cur = onboardingProvider.currentPage;
        final Color curAccent =
            accentColors[cur.clamp(0, accentColors.length - 1)];

        return Scaffold(
          body: Stack(
            children: [
              // ── Liquid Swipe pages ─────────────────────────────────
              LiquidSwipe(
                pages: onboardingProvider.pages.asMap().entries.map((entry) {
                  final index = entry.key;
                  final page = entry.value;
                  return _AnimatedOnboardingPage(
                    page: page,
                    gradientColors: pageGradients[
                        index.clamp(0, pageGradients.length - 1)],
                    accentColor:
                        accentColors[index.clamp(0, accentColors.length - 1)],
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
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withOpacity(0.6),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: curAccent.withOpacity(0.4), width: 1.5),
                        ),
                        child: Icon(Icons.arrow_back_ios_new_rounded,
                            color: curAccent, size: 16),
                      ),
              ),

              // ── Animated dot indicators ────────────────────────────
              Positioned(
                bottom: 120,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingProvider.pages.length,
                    (index) {
                      final bool active =
                          onboardingProvider.currentPage == index;
                      final Color dot =
                          accentColors[index.clamp(0, accentColors.length - 1)];
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 36 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: active
                              ? dot
                              : AppColors.white.withOpacity(0.18),
                          boxShadow: active
                              ? [
                                  BoxShadow(
                                    color: dot.withOpacity(0.6),
                                    blurRadius: 10,
                                  )
                                ]
                              : [],
                        ),
                      );
                    },
                  ),
                ),
              ),

              // ── Bottom action button ───────────────────────────────
              Positioned(
                bottom: 44,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                                begin: const Offset(0, 0.3),
                                end: Offset.zero)
                            .animate(animation),
                        child: child,
                      ),
                    ),
                    child: _AnimatedButton(
                      key: ValueKey(cur),
                      label: cur == onboardingProvider.pages.length - 1
                          ? 'LAUNCH'
                          : 'PROCEED',
                      accentColor: curAccent,
                      onTap: () async {
                        await checkAdsAndOpenUrl(context);
                        if (cur == onboardingProvider.pages.length - 1) {
                          await onboardingProvider.completeOnboarding();
                          pushAndRemoveUntilWithAnimation(
                              context, const HomeScreen());
                        } else {
                          onboardingProvider.controller.animateToPage(
                            page: cur + 1,
                            duration: 700,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
