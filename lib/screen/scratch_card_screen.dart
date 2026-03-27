// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/scratch_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_dialog/common_dialog.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
import 'package:scratcher/scratcher.dart';

class ScratchCardScreen extends StatefulWidget {
  const ScratchCardScreen({super.key});

  @override
  State<ScratchCardScreen> createState() => _ScratchCardScreenState();
}

class _ScratchCardScreenState extends State<ScratchCardScreen> {
  int currentCard = 1;
  bool isScratched = false;

  void _showResultDialog(BuildContext context) {
    final provider = Provider.of<ScratchProvider>(context, listen: false);
    provider.onScratchCompleted();

    CommonDialog.show(
      context,
      success: provider.lastSuccess,
      title: provider.lastSuccess ? "🎉 Congratulations!" : "😢 Try Again",
      message: provider.lastSuccess
          ? "You won ${provider.lastReward} RBX!\nTotal RBX: ${provider.reward}"
          : "This card was not successful. Try again!",
      buttonText: provider.lastSuccess ? "Add Wallet" : "Retry",
      lottieAsset: provider.lastSuccess ? 'assets/lottie/Trophy.json' : null,
      onButtonPressed: () {
        Navigator.pop(context);

        setState(() {
          isScratched = false;
          if (provider.lastSuccess) currentCard++;
        });
        Navigator.pop(context);
      },
    );
  }

  Widget _buildScratchCard(BuildContext context) {
    return Consumer<ScratchProvider>(
      builder: (context, provider, child) {
        String cardText = provider.lastSuccess
            ? "🎁 You won +${provider.lastReward} RBX!"
            : "😢 Sorry, No RBX this time. Try again!";
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.neonPurple.withOpacity(0.15),
                blurRadius: 30,
                spreadRadius: 0,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Scratcher(
              image: Image.asset("assets/icons/scratch_overlay.jpeg"),
              brushSize: 40,
              threshold: 50,
              color: AppColors.surface,
              onThreshold: () {
                if (!isScratched) {
                  provider.onScratchCompleted();
                  setState(() => isScratched = true);
                  _showResultDialog(context);
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                height: 220,
                width: 320,
                decoration: BoxDecoration(
                  gradient: provider.lastSuccess
                      ? LinearGradient(
                          colors: [
                            AppColors.neonGreen.withOpacity(0.15),
                            AppColors.neonBlue.withOpacity(0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : LinearGradient(
                          colors: [
                            AppColors.surface,
                            AppColors.surfaceLight.withOpacity(0.5),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: provider.lastSuccess
                        ? AppColors.neonGreen.withOpacity(0.3)
                        : AppColors.surfaceLight.withOpacity(0.3),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  cardText,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: provider.lastSuccess
                            ? AppColors.neonGreen
                            : AppColors.subTextColor,
                        fontSize: 20,
                      ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NativeAdsScreen(),
      appBar: CommonAppBar(title: "Scratch Card", showBackButton: true),
      body: ChangeNotifierProvider(
        create: (_) => ScratchProvider(),
        builder: (context, child) {
          return Consumer<ScratchProvider>(builder: (context, provider, child) {
            return Column(
              children: [
                height10,
                // Reward display
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.neonGreen.withOpacity(0.15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.monetization_on_rounded,
                            color: AppColors.neonGreen, size: 22),
                        const SizedBox(width: 8),
                        Text(
                          "RBX Reward: ${provider.reward}",
                          style: const TextStyle(
                            color: AppColors.neonGreen,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Scratch instructions
                Text(
                  "Scratch to reveal your reward!",
                  style: TextStyle(
                    color: AppColors.subTextColor,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(child: Center(child: _buildScratchCard(context))),
              ],
            );
          });
        },
      ),
    );
  }
}
