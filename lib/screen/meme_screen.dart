// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/meme_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/constants/app_colors.dart';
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
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  if ((index + 1) % 4 == 0) {
                    return const Padding(
                      padding: EdgeInsets.only(bottom: 16.0),
                      child: BanerAdsScreen(),
                    );
                  }
                  final meme = provider.memes[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: AppColors.neonPurple.withOpacity(0.15),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonPurple.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Meme icon
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.neonPurple.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color:
                                        AppColors.neonPurple.withOpacity(0.3),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.sentiment_very_satisfied_rounded,
                                  color: AppColors.neonPurple,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      meme.title,
                                      style: const TextStyle(
                                        color: AppColors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      meme.description,
                                      style: TextStyle(
                                        color: AppColors.subTextColor,
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Share Bar Footer
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLight.withOpacity(0.2),
                            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                            border: Border(top: BorderSide(color: AppColors.neonPurple.withOpacity(0.1))),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
                                  "Share Meme",
                                  style: TextStyle(
                                    color: AppColors.neonPurple.withOpacity(0.8),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: AppColors.neonPurple,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.share_rounded,
                                      color: AppColors.white, size: 16),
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
            );
          },
        );
      },
    );
  }
}
