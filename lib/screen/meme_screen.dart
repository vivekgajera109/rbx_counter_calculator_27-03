// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/meme_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_style.dart';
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
            return Scaffold(
              appBar: CommonAppBar(title: "Memes", showBackButton: true),
              body: ListView.builder(
                itemCount: provider.memes.length,
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index) {
                  if ((index + 1) % 4 == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: const BanerAdsScreen(),
                    );
                  }
                  final meme = provider.memes[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.neonPurple.withOpacity(0.1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Meme icon
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.neonPurple.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  AppColors.neonPurple.withOpacity(0.2),
                            ),
                          ),
                          child: const Icon(
                            Icons.sentiment_very_satisfied_rounded,
                            color: AppColors.neonPurple,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meme.title,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                meme.description,
                                style: AppTextStyle.normalRegular12.copyWith(
                                    color: AppColors.subTextColor),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Share button
                        GestureDetector(
                          onTap: () {
                            final String content =
                                "${meme.title}\n\n${meme.description}";
                            Share.share(
                              content,
                              subject: meme.title,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.neonGradient,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppColors.neonBlue.withOpacity(0.25),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Icon(Icons.share,
                                color: AppColors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
