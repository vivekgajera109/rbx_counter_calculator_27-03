import 'dart:developer';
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

  // Unique accent colors for each card to match home screen style
  static const List<Color> _cardAccents = [
    AppColors.neonBlue,
    AppColors.neonPurple,
    AppColors.neonGreen,
    AppColors.neonOrange,
    AppColors.neonPink,
    Color(0xFF6366F1),
    Color(0xFF0EA5E9),
    Color(0xFFEC4899),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(
        title: "All Calculator",
        showBackButton: true,
      ),
      body: Consumer<CalculatorProvider>(
        builder: (context, calculatorProvider, child) {
          final calculators = calculatorProvider.calculators;

          final chunks = <List<CalculatorModel>>[];
          for (var i = 0; i < calculators.length; i += 4) {
            final end =
                (i + 4 < calculators.length) ? i + 4 : calculators.length;
            chunks.add(calculators.sublist(i, end));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chunks.length * 2 - 1,
            itemBuilder: (context, index) {
              if (index.isOdd) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: NativeAdsScreen(),
                );
              }

              final chunkIndex = index ~/ 2;
              final chunk = chunks[chunkIndex];

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: chunk.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1 / 1.05,
                ),
                itemBuilder: (context, i) {
                  final model = chunk[i];
                  // Calculate absolute index for color determinisng
                  final absoluteIndex = (chunkIndex * 4) + i;
                  final accentColor =
                      _cardAccents[absoluteIndex % _cardAccents.length];

                  return _CalculatorFeatureCard(
                    item: model,
                    accentColor: accentColor,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

/// Premium gaming-style feature card for calculator screen
class _CalculatorFeatureCard extends StatelessWidget {
  final CalculatorModel item;
  final Color accentColor;

  const _CalculatorFeatureCard({
    required this.item,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (item.title == "Play Game") {
          await checkAdsAndOpenUrl(context)
              .then((value) => log("Link opened"))
              .catchError((error) => log("Error opening link: $error"));
        } else {
          await checkAdsAndOpenUrl(context)
              .then((value) => log("Link opened"))
              .catchError((error) => log("Error opening link: $error"));
          Future.delayed(const Duration(seconds: 1), () {
            navigateWithAnimation(
              context,
              CalculatorScreen(model: item),
            );
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.6),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: accentColor.withOpacity(0.12),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon + Ad tag row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon with colored glow
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: accentColor.withOpacity(0.2),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accentColor.withOpacity(0.15),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      item.icon,
                      color: accentColor,
                      width: 26,
                      height: 26,
                    ),
                  ),
                ),
                if (item.isGame == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: accentColor.withOpacity(0.25),
                      ),
                    ),
                    child: Text(
                      'Ad',
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            // Title
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 4),
            // Subtitle
            Text(
              item.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.subTextColor,
                fontSize: 11,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            // Bottom accent line
            Container(
              height: 3,
              width: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [accentColor, accentColor.withOpacity(0.2)],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
