import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/ads_provider.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class NativeAdsScreen extends StatelessWidget {
  const NativeAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adsProvider = Provider.of<AdsProvider>(context);

    if (!adsProvider.isAdsShow) {
      return const SizedBox.shrink(); // Hide completely
    }

    final random = Random();
    final img =
        adsProvider.adsImages[random.nextInt(adsProvider.adsImages.length)];
    final logo =
        adsProvider.adsImages[random.nextInt(adsProvider.adsImages.length)];
    final title =
        adsProvider.adTitles[random.nextInt(adsProvider.adTitles.length)];
    final subtitle =
        adsProvider.adSubtitles[random.nextInt(adsProvider.adSubtitles.length)];
    final button = adsProvider
        .buttonTitles[random.nextInt(adsProvider.buttonTitles.length)];

    const Color premiumGold = Color(0xFFC9A200);

    return GestureDetector(
      onTap: () async => await checkAdsAndOpenUrl(context),
      child: Container(
        // margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF242424), Color(0xFF1D1D1D)],
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withOpacity(0.04),
            width: 0.35,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              offset: const Offset(6, 6),
              blurRadius: 18,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Section - Logo & Text
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.05), width: 0.5),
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
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            fontFamily: "Inter",
                            letterSpacing: 0.4,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            fontFamily: "Inter",
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                          color: premiumGold.withOpacity(0.3), width: 0.8),
                    ),
                    child: const Text(
                      "AD",
                      style: TextStyle(
                        color: premiumGold,
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.0,
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Middle Image Banner (Cinematic Cut)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(img),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: CommonOutlineButton(
                height: 40,
                radius: 14,
                borderColor: premiumGold,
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

    if (!adsProvider.isAdsShow) {
      return const SizedBox.shrink();
    }

    final r = Random();
    final logo = adsProvider.adsImages[r.nextInt(adsProvider.adsImages.length)];
    final title = adsProvider.adTitles[r.nextInt(adsProvider.adTitles.length)];
    final subtitle =
        adsProvider.adSubtitles[r.nextInt(adsProvider.adSubtitles.length)];
    final btn =
        adsProvider.buttonTitles[r.nextInt(adsProvider.buttonTitles.length)];

    const Color premiumGold = Color(0xFFC9A200);

    return GestureDetector(
      onTap: () async => await checkAdsAndOpenUrl(context),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF242424), Color(0xFF1D1D1D)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.04),
            width: 0.35,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              offset: const Offset(4, 4),
              blurRadius: 12,
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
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
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            fontFamily: "Inter",
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            fontSize: 10,
                            fontFamily: "Inter",
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: premiumGold.withOpacity(0.2)),
                    ),
                    child: const Text(
                      "AD",
                      style: TextStyle(
                        color: premiumGold,
                        fontSize: 7,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: CommonOutlineButton(
                height: 38,
                radius: 12,
                title: btn,
                borderColor: premiumGold.withOpacity(0.5),
                onTap: () async => await checkAdsAndOpenUrl(context),
              ),
            )
          ],
        ),
      ),
    );
  }
}
