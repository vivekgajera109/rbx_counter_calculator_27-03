import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_colors.dart';

// Padding
const EdgeInsets horizonatal20 = EdgeInsets.symmetric(horizontal: 20);
EdgeInsets customVerticalHorizontal20({double vertical = 0}) =>
    EdgeInsets.symmetric(horizontal: 20, vertical: vertical);

// Sizedbox
SizedBox customWidth(double width) => SizedBox(width: width);
const SizedBox width05 = SizedBox(width: 05);
const SizedBox width10 = SizedBox(width: 10);
const SizedBox width15 = SizedBox(width: 15);

SizedBox customHeight(double height) => SizedBox(height: height);
const SizedBox height05 = SizedBox(height: 05);
const SizedBox height10 = SizedBox(height: 10);
const SizedBox height15 = SizedBox(height: 15);
const SizedBox height20 = SizedBox(height: 20);
const SizedBox height16 = SizedBox(height: 16);

// Border Radius
BorderRadius circularBorderRadius(double radius) =>
    BorderRadius.circular(radius);
BorderRadius circular5BorderRadius = BorderRadius.circular(4);
BorderRadius circular8BorderRadius = BorderRadius.circular(8);
BorderRadius circular10BorderRadius = BorderRadius.circular(10);
BorderRadius circular15BorderRadius = BorderRadius.circular(15);
BorderRadius circular20BorderRadius = BorderRadius.circular(20);
BorderRadius circular24BorderRadius = BorderRadius.circular(24);
BorderRadius circular25BorderRadius = BorderRadius.circular(25);
BorderRadius circular30BorderRadius = BorderRadius.circular(30);

// ========== GLASSMORPHISM DECORATIONS ==========

/// Glassmorphism card decoration
BoxDecoration glassDecoration({
  double borderRadius = 20,
  Color? borderColor,
  double borderWidth = 0.5,
}) {
  return BoxDecoration(
    color: AppColors.surface.withOpacity(0.6),
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(
      color: borderColor ?? AppColors.neonBlue.withOpacity(0.15),
      width: borderWidth,
    ),
  );
}

/// Glassmorphism card with blur effect (use inside a ClipRRect + BackdropFilter)
BoxDecoration glassBlurDecoration({
  double borderRadius = 20,
  Color? borderColor,
}) {
  return BoxDecoration(
    color: AppColors.surface.withOpacity(0.4),
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(
      color: borderColor ?? AppColors.white.withOpacity(0.08),
      width: 1,
    ),
  );
}

// ========== NEON GLOW SHADOWS ==========

/// Neon blue glow shadow
List<BoxShadow> neonBlueGlow({double blur = 20, double opacity = 0.3}) {
  return [
    BoxShadow(
      color: AppColors.neonBlue.withOpacity(opacity),
      blurRadius: blur,
      spreadRadius: 0,
    ),
  ];
}

/// Neon purple glow shadow
List<BoxShadow> neonPurpleGlow({double blur = 20, double opacity = 0.3}) {
  return [
    BoxShadow(
      color: AppColors.neonPurple.withOpacity(opacity),
      blurRadius: blur,
      spreadRadius: 0,
    ),
  ];
}

/// Neon green glow shadow
List<BoxShadow> neonGreenGlow({double blur = 20, double opacity = 0.3}) {
  return [
    BoxShadow(
      color: AppColors.neonGreen.withOpacity(opacity),
      blurRadius: blur,
      spreadRadius: 0,
    ),
  ];
}

/// Subtle surface shadow (for cards)
List<BoxShadow> subtleShadow() {
  return [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
}

// ========== GRADIENT PRESETS ==========

/// Primary neon gradient (blue → purple)
LinearGradient neonGradient({
  Alignment begin = Alignment.topLeft,
  Alignment end = Alignment.bottomRight,
}) {
  return LinearGradient(
    colors: AppColors.neonGradient,
    begin: begin,
    end: end,
  );
}

/// Green neon gradient
LinearGradient greenNeonGradient({
  Alignment begin = Alignment.topLeft,
  Alignment end = Alignment.bottomRight,
}) {
  return LinearGradient(
    colors: AppColors.greenGradient,
    begin: begin,
    end: end,
  );
}

/// Surface gradient (subtle dark variation)
LinearGradient surfaceGradient() {
  return const LinearGradient(
    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
