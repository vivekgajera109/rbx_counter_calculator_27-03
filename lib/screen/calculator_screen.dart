import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/calculator_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/constants/app_colors.dart';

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

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await checkAdsAndOpenUrl(context);
        if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BanerAdsScreen(), // Double Stack: Banner
          ],
        ),
        appBar: CommonAppBar(
            title: widget.model.title,
            subtitle: "CONVERT ENGINE",
            showBackButton: true),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const BanerAdsScreen(), // Top Banner Ad
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header Card with Icon (Neumorphic)
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.04),
                          width: 0.35,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            offset: const Offset(8, 8),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: const Color(0xFF181818),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.04),
                                  width: 1),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: SvgPicture.asset(
                              widget.model.icon,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "CONVERT FROM".toUpperCase(),
                                  style: TextStyle(
                                    color: AppColors.white.withOpacity(0.35),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.8,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${widget.model.from} to ${widget.model.to}"
                                      .toUpperCase(),
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.2,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Input Area (Modern Neumorphic)
                    Text(
                      "ENTER AMOUNT".toUpperCase(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.white.withOpacity(0.3),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF181818),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.03),
                            width: 0.8),
                      ),
                      child: TextField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            fontFamily: 'Inter'),
                        decoration: InputDecoration(
                          hintText: "0.0",
                          hintStyle: TextStyle(
                              color: AppColors.white.withOpacity(0.1)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 24),
                          border: InputBorder.none,
                          suffixText: widget.model.from.toUpperCase(),
                          suffixStyle: const TextStyle(
                            color: AppColors.neonPurple,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Convert Button
                    CommonButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        final value = double.tryParse(controller.text) ?? 0.0;
                        setState(() {
                          result = provider.convert(value, widget.model);
                        });
                      },
                      title: 'CONVERT NOW',
                    ),

                    const SizedBox(height: 35),

                    // Result Display (Premium Neumorphic)
                    if (result != null)
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: AppColors.neonPurple.withOpacity(0.1),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              offset: const Offset(10, 10),
                              blurRadius: 30,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              "CONVERTED RESULT".toUpperCase(),
                              style: TextStyle(
                                color: AppColors.white.withOpacity(0.3),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.0,
                              ),
                            ),
                            const SizedBox(height: 20),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment:
                                    CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  TweenAnimationBuilder<double>(
                                    duration:
                                        const Duration(milliseconds: 1200),
                                    curve: Curves.easeOutExpo,
                                    tween: Tween<double>(
                                      begin: 0,
                                      end: result?.toDouble() ?? 0,
                                    ),
                                    builder: (context, value, child) {
                                      return Text(
                                        value.toStringAsFixed(1),
                                        style: const TextStyle(
                                          color: AppColors.neonPurple,
                                          fontSize: 48,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: -1.0,
                                          height: 1.1,
                                          fontFamily: 'Inter',
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    widget.model.to.toUpperCase(),
                                    style: const TextStyle(
                                      color: AppColors.neonPurple,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 30),
                            CommonOutlineButton(
                              onTap: () async {
                                await checkAdsAndOpenUrl(context);
                                Future.delayed(
                                    const Duration(milliseconds: 100), () {
                                  setState(() {
                                    result = null;
                                    controller.clear();
                                  });
                                });
                              },
                              title: 'DONE',
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 20),
                    const NativeAdsScreen(), // Inline Native Ad
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
