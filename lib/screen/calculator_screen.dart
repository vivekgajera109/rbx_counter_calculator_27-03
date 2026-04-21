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
        backgroundColor: Colors.black,
        bottomNavigationBar: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BanerAdsScreen(), 
          ],
        ),
        appBar: CommonAppBar(
            title: widget.model.title,
            subtitle: "INTEL ENGINE",
            showBackButton: true),
        body: Stack(
          children: [
            // Ambient Background
            const _CalculatorBackground(),
            
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const BanerAdsScreen(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // PREMIUM HEADER CARD
                        _buildHeaderCard(),

                        const SizedBox(height: 40),

                        // INPUT AREA
                        _buildInputSection(),

                        const SizedBox(height: 40),

                        // CONVERT BUTTON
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

                        const SizedBox(height: 40),

                        // DYNAMIC RESULT DISPLAY
                        if (result != null) _buildResultDisplay(),

                        const SizedBox(height: 20),
                        const NativeAdsScreen(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            padding: const EdgeInsets.all(14),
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
                  "ACTIVE CONVERSION",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.3),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${widget.model.from} → ${widget.model.to}".toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Column(
      children: [
        Text(
          "ENTER AMOUNT",
          style: TextStyle(
            color: Colors.white.withOpacity(0.3),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 3.0,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF141414),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.0),
            decoration: InputDecoration(
              hintText: "0.0",
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.1)),
              contentPadding: const EdgeInsets.all(28),
              border: InputBorder.none,
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Center(
                  widthFactor: 1.0,
                  child: Text(
                    widget.model.from.characters.take(3).toString().toUpperCase(),
                    style: const TextStyle(color: AppColors.neonBlue, fontWeight: FontWeight.w900, fontSize: 12),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultDisplay() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.neonPurple.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonPurple.withOpacity(0.05),
            blurRadius: 40,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "ENGINE CALCULATION",
            style: TextStyle(
              color: AppColors.neonPurple.withOpacity(0.5),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 4.0,
            ),
          ),
          const SizedBox(height: 24),
          FittedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                TweenAnimationBuilder<double>(
                  duration: const Duration(seconds: 1),
                  curve: Curves.easeOutExpo,
                  tween: Tween<double>(begin: 0, end: result ?? 0),
                  builder: (context, value, child) {
                    return Text(
                      value.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 54,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.0,
                      ),
                    );
                  },
                ),
                const SizedBox(width: 12),
                Text(
                  widget.model.to.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.neonPurple,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          CommonButton(
            onPressed: () {
              setState(() {
                result = null;
                controller.clear();
              });
            },
            title: 'RESET',
          ),
        ],
      ),
    );
  }
}

class _CalculatorBackground extends StatelessWidget {
  const _CalculatorBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.black),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 300,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.neonBlue.withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
