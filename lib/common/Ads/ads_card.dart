import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/ads_provider.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class NativeAdsScreen extends StatelessWidget {
  const NativeAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adsProvider = Provider.of<AdsProvider>(context);

    if (!adsProvider.adsEnabled) {
      return const SizedBox.shrink(); // Hide completely
    }

    final random = Random();
    final img = adsProvider.adsImages[random.nextInt(adsProvider.adsImages.length)];
    final logo = adsProvider.adsImages[random.nextInt(adsProvider.adsImages.length)];
    final title = adsProvider.adTitles[random.nextInt(adsProvider.adTitles.length)];
    final subtitle = adsProvider.adSubtitles[random.nextInt(adsProvider.adSubtitles.length)];
    final button = adsProvider.buttonTitles[random.nextInt(adsProvider.buttonTitles.length)];

    return GestureDetector(
      onTap: () async => await checkAdsAndOpenUrl(context),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.neonBlue.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonBlue.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Section - Logo & Text
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.neonBlue.withOpacity(0.3)),
                      image: DecorationImage(
                        image: AssetImage(logo),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            fontFamily: "Inter",
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.neonBlue.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.neonBlue.withOpacity(0.4)),
                    ),
                    child: const Text(
                      "AD",
                      style: TextStyle(
                        color: AppColors.neonBlue,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  )
                ],
              ),
            ),
            
            // Middle Image Banner
            Container(
              width: double.infinity,
              height: 120, // Keep exact height for consistency
              decoration: BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(
                    color: AppColors.neonBlue.withOpacity(0.2), 
                    width: 1,
                  ),
                ),
                image: DecorationImage(
                  image: AssetImage(img),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.all(12),
              child: CommonOutlineButton(
                radius: 12,
                onTap: () async => await checkAdsAndOpenUrl(context),
                title: button,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BanerAdsScreen extends StatelessWidget {
  const BanerAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adsProvider = Provider.of<AdsProvider>(context);

    if (!adsProvider.adsEnabled) {
      return const SizedBox.shrink();
    }

    final r = Random();
    final logo = adsProvider.adsImages[r.nextInt(adsProvider.adsImages.length)];
    final title = adsProvider.adTitles[r.nextInt(adsProvider.adTitles.length)];
    final subtitle = adsProvider.adSubtitles[r.nextInt(adsProvider.adSubtitles.length)];
    final btn = adsProvider.buttonTitles[r.nextInt(adsProvider.buttonTitles.length)];

    return GestureDetector(
      onTap: () async => await checkAdsAndOpenUrl(context),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.neonPurple.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonPurple.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.neonPurple.withOpacity(0.3)),
                      image: DecorationImage(
                        image: AssetImage(logo),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            fontFamily: "Inter",
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.neonPurple.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.neonPurple.withOpacity(0.4)),
                    ),
                    child: const Text(
                      "AD",
                      style: TextStyle(
                        color: AppColors.neonPurple,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
              child: CommonOutlineButton(
                radius: 12,
                title: btn,
                borderColor: AppColors.neonPurple, // Make banner ad stand out in purple
                onTap: () async => await checkAdsAndOpenUrl(context),
              ),
            )
          ],
        ),
      ),
    );
  }
}
