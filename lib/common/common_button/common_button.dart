// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../constants/app_style.dart';
import '../../constants/static_decoration.dart';
import '/constants/app_colors.dart';

class CommonButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final TextStyle? style;
  final EdgeInsetsGeometry? margin;
  final bool boxShadow;

  const CommonButton({
    super.key,
    required this.title,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius = 16,
    this.style,
    this.margin,
    this.boxShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: margin ?? const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius!),
          color: backgroundColor ?? AppColors.surface,
          border: Border.all(
            color: isDisabled
                ? AppColors.neonBlue.withOpacity(0.2)
                : AppColors.neonBlue.withOpacity(0.4),
            width: 1,
          ),
          boxShadow: boxShadow && !isDisabled
              ? [
                  BoxShadow(
                    color: AppColors.neonBlue.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: style?.copyWith(
                  fontFamily: "Inter",
                  color: isDisabled
                      ? (textColor ?? AppColors.neonBlue.withOpacity(0.5))
                      : textColor ?? AppColors.neonBlue,
                ) ??
                AppTextStyle.bold20.copyWith(
                  fontFamily: "Inter",
                  color: isDisabled
                      ? (textColor ?? AppColors.neonBlue.withOpacity(0.5))
                      : textColor ?? AppColors.neonBlue,
                ),
          ),
        ),
      ),
    );
  }
}

class CommonOutlineButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? borderColor;
  final TextStyle? style;
  final double? width;
  final double? height;
  final bool boxShadow;
  final bool isBorder;
  final double? radius;
  final Widget? child;
  const CommonOutlineButton({
    super.key,
    required this.title,
    this.onTap,
    this.textColor,
    this.borderColor,
    this.style,
    this.width,
    this.height,
    this.boxShadow = false,
    this.isBorder = true,
    this.child,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasBorderOverride = borderColor != null && borderColor != Colors.transparent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          gradient: hasBorderOverride
              ? null
              : LinearGradient(
                  colors: AppColors.neonGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          color: hasBorderOverride ? AppColors.surface : null,
          border: Border.all(
            color: borderColor ?? AppColors.neonBlue.withOpacity(0.3),
            width: hasBorderOverride ? 2 : 0.5,
          ),
          borderRadius: BorderRadius.circular(radius ?? 16),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonBlue.withOpacity(0.12),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child ??
            Text(
              title,
              style: style?.copyWith(
                    fontFamily: "Inter",
                    color: textColor ?? AppColors.white,
                  ) ??
                  AppTextStyle.semiBold15.copyWith(
                    fontFamily: "Inter",
                    color: textColor ?? AppColors.white,
                  ),
              textAlign: TextAlign.center,
            ),
      ),
    );
  }
}

class CommonOutlineIconButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final TextStyle? style;
  final double? width;
  final double? height;
  final bool boxShadow;

  const CommonOutlineIconButton({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.color,
    this.textColor,
    this.borderColor,
    this.style,
    this.width,
    this.height,
    this.boxShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? (kIsWeb ? 50 : 40),
        width: width ?? double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color ?? AppColors.surface,
          border: Border.all(
            color: borderColor ?? AppColors.neonBlue.withOpacity(0.3),
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: boxShadow
              ? [
                  BoxShadow(
                    color: AppColors.neonBlue.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  )
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: textColor ?? AppColors.neonBlue),
            width05,
            Text(
              title,
              style: style?.copyWith(
                    fontFamily: "Inter",
                    color: textColor ?? AppColors.neonBlue,
                  ) ??
                  AppTextStyle.normalRegular15.copyWith(
                    fontFamily: "Inter",
                    color: textColor ?? AppColors.neonBlue,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class LocationButton extends StatelessWidget {
  final VoidCallback? onTap;

  const LocationButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 37,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.neonGradient,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.location_on_outlined,
          color: AppColors.white,
        ),
      ),
    );
  }
}
