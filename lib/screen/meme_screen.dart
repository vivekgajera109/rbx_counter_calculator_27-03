// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/meme_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:share_plus/share_plus.dart';

class MemeScreen extends StatelessWidget {
  const MemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MemeProvider(),
      builder: (context, child) {
        return Consumer<MemeProvider>(
          builder: (context, provider, child) {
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
                    title: "Memes",
                    subtitle: "COMEDY HUB",
                    showBackButton: true),
                bottomNavigationBar: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const BanerAdsScreen(), // Double Stack: Banner
                  ],
                ),
                body: Column(
                  children: [
                    const BanerAdsScreen(), // Top Banner Ad
                    Expanded(
                      child: ListView.builder(
                        itemCount: provider.memes.length,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        itemBuilder: (context, index) {
                          if ((index + 1) % 2 == 0) {
                            return const Padding(
                              padding: EdgeInsets.only(bottom: 24.0),
                              child:
                                  NativeAdsScreen(), // Inline Ad (High Frequency)
                            );
                          }
                          final meme = provider.memes[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 24),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF242424), Color(0xFF1F1F1F)],
                              ),
                              borderRadius: BorderRadius.circular(26),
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(22),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Meme icon (Clean Circle)
                                      Container(
                                        width: 54,
                                        height: 54,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF181818),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.04),
                                              width: 1),
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons
                                                .sentiment_very_satisfied_rounded,
                                            color: AppColors.white,
                                            size: 26,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 18),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              meme.title.toUpperCase(),
                                              style: const TextStyle(
                                                color: AppColors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: -0.2,
                                                fontFamily: 'Inter',
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              meme.description,
                                              style: TextStyle(
                                                color: AppColors.white
                                                    .withOpacity(0.4),
                                                fontSize: 13,
                                                height: 1.4,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Inter',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Share Bar Footer (Subtle)
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.02),
                                    borderRadius: const BorderRadius.vertical(
                                        bottom: Radius.circular(26)),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 22, vertical: 14),
                                  child: GestureDetector(
                                    onTap: () {
                                      final String content =
                                          "${meme.title}\n\n${meme.description}";
                                      Share.share(
                                        content,
                                        subject: meme.title,
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          "Share Meme".toUpperCase(),
                                          style: TextStyle(
                                            color: const Color(0xFFC9A200)
                                                .withOpacity(0.9),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          padding: const EdgeInsets.all(7),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFC9A200)
                                                .withOpacity(0.12),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color: const Color(0xFFC9A200)
                                                    .withOpacity(0.3),
                                                width: 0.8),
                                          ),
                                          child: const Icon(Icons.share_rounded,
                                              color: Color(0xFFC9A200),
                                              size: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
