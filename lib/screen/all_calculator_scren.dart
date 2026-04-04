import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/screen/calculator_screen.dart';
import '../Provider/calculator_provider.dart';

class AllCalculatorScren extends StatelessWidget {
  const AllCalculatorScren({super.key});

  @override
  Widget build(BuildContext context) {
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
        appBar: const CommonAppBar(
          title: "All Calculator",
          subtitle: "ROBOX COUNTERS",
          showBackButton: true,
        ),
        body: Column(
          children: [
            const BanerAdsScreen(), // Top Banner Ad
            Expanded(
              child: Consumer<CalculatorProvider>(
                builder: (context, calculatorProvider, child) {
                  final calculators = calculatorProvider.calculators;

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 26),
                    physics: const BouncingScrollPhysics(),
                    itemCount: (calculators.length / 2).ceil(),
                    itemBuilder: (context, index) {
                      int firstIndex = index * 2;
                      int secondIndex = firstIndex + 1;

                      if (firstIndex >= calculators.length) return null;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: _CalculatorFeatureCard(
                                  item: calculators[firstIndex]),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: secondIndex < calculators.length
                                  ? _CalculatorFeatureCard(
                                      item: calculators[secondIndex])
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const BanerAdsScreen(), // Double Stack: Banner
          ],
        ),
      ),
    );
  }
}

class _CalculatorFeatureCard extends StatelessWidget {
  final CalculatorModel item;

  const _CalculatorFeatureCard({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await checkAdsAndOpenUrl(context);
        Future.delayed(const Duration(milliseconds: 100), () {
          navigateWithAnimation(
            context,
            CalculatorScreen(model: item),
          );
        });
      },
      child: Stack(
        children: [
          Container(
            height: 185, // Same as Home Screen Square Card
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF242424),
                  Color(0xFF1F1F1F),
                  Color(0xFF1F1F1F),
                ],
                stops: [0.0, 0.4, 1.0],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.04),
                width: 0.35,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.015),
                  offset: const Offset(-8, -8),
                  blurRadius: 20,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.55),
                  offset: const Offset(10, 10),
                  blurRadius: 30,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon Circle (Same as Home)
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.04), width: 1),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: SvgPicture.asset(
                    item.icon,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                // Text Content
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.white.withOpacity(0.35),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),

          // Badge (Gold Dot style for proper look)
          Positioned(
            top: 18,
            right: 18,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: const Color(0xFFC9A200),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFC9A200).withOpacity(0.4),
                    blurRadius: 6,
                    spreadRadius: 1,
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
