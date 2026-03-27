// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_style.dart';
import '/constants/app_colors.dart';
import '../../helper/remote_config_service.dart';

class CommonButton extends StatefulWidget {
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
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onPressed != null) {
      HapticFeedback.lightImpact(); // Tactile feedback
      _controller.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onPressed != null) _controller.reverse();
  }

  void _onTapCancel() {
    if (widget.onPressed != null) _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: () {
        if (!isDisabled) {
          checkAdsAndOpenUrl(context);
          widget.onPressed!();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius!),
            gradient: isDisabled
                ? null
                : (widget.backgroundColor == null
                    ? const LinearGradient(
                        colors: AppColors.neonGradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null),
            color: isDisabled
                ? AppColors.surfaceLight.withOpacity(0.5)
                : widget.backgroundColor,
            boxShadow: widget.boxShadow && !isDisabled
                ? [
                    BoxShadow(
                      color: (widget.backgroundColor ?? AppColors.neonPurple)
                          .withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                    BoxShadow(
                      color: AppColors.neonBlue.withOpacity(0.2),
                      blurRadius: 40,
                      spreadRadius: -5,
                    ),
                  ]
                : [],
            border: Border.all(
              color: isDisabled
                  ? Colors.transparent
                  : AppColors.neonBlue.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              widget.title.toUpperCase(),
              style: widget.style?.copyWith(
                    fontFamily: "Inter",
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w900,
                    color: isDisabled
                        ? AppColors.subTextColor
                        : (widget.textColor ?? AppColors.white),
                  ) ??
                  AppTextStyle.bold20.copyWith(
                    fontFamily: "Inter",
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: isDisabled
                        ? AppColors.subTextColor
                        : (widget.textColor ?? AppColors.white),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class CommonOutlineButton extends StatefulWidget {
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
  State<CommonOutlineButton> createState() => _CommonOutlineButtonState();
}

class _CommonOutlineButtonState extends State<CommonOutlineButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onTap != null) {
      HapticFeedback.lightImpact(); // Tactile feedback
      _controller.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onTap != null) _controller.reverse();
  }

  void _onTapCancel() {
    if (widget.onTap != null) _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasBorderOverride =
        widget.borderColor != null && widget.borderColor != Colors.transparent;
    final bool isDisabled = widget.onTap == null;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: () {
        if (!isDisabled) {
          checkAdsAndOpenUrl(context);
          widget.onTap!();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width ?? double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(
              color: isDisabled
                  ? AppColors.subTextColor.withOpacity(0.3)
                  : (widget.borderColor ?? AppColors.neonBlue),
              width: hasBorderOverride ? 2 : 1.5,
            ),
            borderRadius: BorderRadius.circular(widget.radius ?? 16),
            boxShadow: (widget.boxShadow && !isDisabled)
                ? [
                    BoxShadow(
                      color: (widget.borderColor ?? AppColors.neonBlue)
                          .withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: widget.child ??
              Text(
                widget.title.toUpperCase(),
                style: widget.style?.copyWith(
                      fontFamily: "Inter",
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w800,
                      color: isDisabled
                          ? AppColors.subTextColor
                          : (widget.textColor ??
                              (widget.borderColor ?? AppColors.neonBlue)),
                    ) ??
                    AppTextStyle.semiBold15.copyWith(
                      fontFamily: "Inter",
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w800,
                      color: isDisabled
                          ? AppColors.subTextColor
                          : (widget.textColor ??
                              (widget.borderColor ?? AppColors.neonBlue)),
                    ),
                textAlign: TextAlign.center,
              ),
        ),
      ),
    );
  }
}

class CommonOutlineIconButton extends StatefulWidget {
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
  State<CommonOutlineIconButton> createState() =>
      _CommonOutlineIconButtonState();
}

class _CommonOutlineIconButtonState extends State<CommonOutlineIconButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onTap != null) {
      HapticFeedback.lightImpact(); // Tactile feedback
      _controller.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onTap != null) _controller.reverse();
  }

  void _onTapCancel() {
    if (widget.onTap != null) _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onTap == null;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: () {
        if (!isDisabled) {
          checkAdsAndOpenUrl(context);
          widget.onTap!();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: widget.height ?? (kIsWeb ? 52 : 48),
          width: widget.width ?? double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.color ?? AppColors.surface,
            border: Border.all(
              color: isDisabled
                  ? AppColors.subTextColor.withOpacity(0.3)
                  : (widget.borderColor ?? AppColors.neonBlue.withOpacity(0.6)),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: (widget.boxShadow && !isDisabled)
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
              Icon(
                widget.icon,
                color: isDisabled
                    ? AppColors.subTextColor
                    : (widget.textColor ?? AppColors.neonBlue),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                widget.title.toUpperCase(),
                style: widget.style?.copyWith(
                      fontFamily: "Inter",
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                      color: isDisabled
                          ? AppColors.subTextColor
                          : (widget.textColor ?? AppColors.neonBlue),
                    ) ??
                    AppTextStyle.normalRegular15.copyWith(
                      fontFamily: "Inter",
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                      color: isDisabled
                          ? AppColors.subTextColor
                          : (widget.textColor ?? AppColors.neonBlue),
                    ),
              ),
            ],
          ),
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
      onTap: () {
        if (onTap != null) {
          HapticFeedback.lightImpact();
          checkAdsAndOpenUrl(context);
          onTap!();
        }
      },
      child: Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: AppColors.neonGradient,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonPurple.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 4),
            )
          ],
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.location_on_rounded,
          color: AppColors.white,
          size: 24,
        ),
      ),
    );
  }
}
