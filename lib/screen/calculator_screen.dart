// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/calculator_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class CalculatorScreen extends StatefulWidget {
  final CalculatorModel model;

  const CalculatorScreen({super.key, required this.model});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController controller = TextEditingController();
  double? result;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CalculatorProvider>();

    return Scaffold(
      bottomNavigationBar: NativeAdsScreen(),
      appBar: CommonAppBar(title: widget.model.title, showBackButton: true),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Card with Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.neonPurple.withOpacity(0.15),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonPurple.withOpacity(0.06),
                      blurRadius: 30,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.neonPurple.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.neonPurple.withOpacity(0.2),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonPurple.withOpacity(0.2),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          widget.model.icon,
                          color: AppColors.neonPurple,
                          width: 28,
                          height: 28,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Convert",
                            style: TextStyle(
                              color: AppColors.subTextColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${widget.model.from} to ${widget.model.to}",
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Input Field Area
              Text(
                "Enter amount",
                style: TextStyle(
                  color: AppColors.subTextColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonBlue.withOpacity(0.05),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                      color: AppColors.neonBlue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: "Amount in ${widget.model.from}",
                    labelStyle: TextStyle(
                      color: AppColors.subTextColor.withOpacity(0.8),
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                    ),
                    floatingLabelStyle: const TextStyle(
                      color: AppColors.neonBlue,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Icon(
                        Icons.calculate_rounded,
                        color: AppColors.neonBlue.withOpacity(0.8),
                        size: 24,
                      ),
                    ),
                    prefixIconConstraints:
                        const BoxConstraints(minWidth: 50, minHeight: 50),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 20),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide:
                          BorderSide(color: AppColors.surfaceLight, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide:
                          BorderSide(color: AppColors.surfaceLight, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                          color: AppColors.neonBlue, width: 1.5),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Glowing Convert Button
              CommonOutlineButton(
                onTap: () {
                  FocusScope.of(context).unfocus(); // Dismiss keyboard
                  final value = double.tryParse(controller.text) ?? 0.0;
                  setState(() {
                    result = provider.convert(value, widget.model);
                  });
                },
                title: 'Convert Now',
              ),

              const SizedBox(height: 30),

              // Result Display
              if (result != null)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.neonGreen.withOpacity(0.12),
                        const Color(0xFF132F4C),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: AppColors.neonGreen.withOpacity(0.3),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.neonGreen.withOpacity(0.15),
                        blurRadius: 40,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Little accent line at top
                      Container(
                        height: 4,
                        width: 40,
                        decoration: BoxDecoration(
                          color: AppColors.neonGreen,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Converted Amount",
                        style: TextStyle(
                          color: AppColors.subTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 1200),
                              curve: Curves.easeOutExpo,
                              tween: Tween<double>(
                                begin: 0,
                                end: result?.toDouble() ?? 0,
                              ),
                              builder: (context, value, child) {
                                return Text(
                                  value.toStringAsFixed(1),
                                  style: const TextStyle(
                                    color: AppColors.neonGreen,
                                    fontSize: 42,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1,
                                    height: 1.1,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            Text(
                              widget.model.to,
                              style: TextStyle(
                                color: AppColors.neonGreen.withOpacity(0.8),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      CommonOutlineButton(
                        onTap: () async {
                          await checkAdsAndOpenUrl(context)
                              .then(
                                (value) => log("Link opened"),
                              )
                              .catchError(
                                (error) => log("Error opening link: $error"),
                              );
                          Future.delayed(const Duration(seconds: 1), () {
                            setState(() {
                              result = null;
                              controller.clear();
                              Navigator.pop(context);
                            });
                          });
                        },
                        title: 'Done',
                        borderColor: AppColors.neonGreen.withOpacity(0.5),
                        textColor: AppColors.neonGreen,
                        boxShadow: false,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}
