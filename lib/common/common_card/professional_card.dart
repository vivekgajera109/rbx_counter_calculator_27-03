// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rbx_counter/Provider/calculator_provider.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_style.dart';
import 'package:rbx_counter/constants/static_decoration.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/model/card_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfessionalCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool showAdsTag;
  final bool isFullWidth;
  final CardModel card;

  const ProfessionalCard({
    super.key,
    required this.card,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.showAdsTag = false,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await checkAdsAndOpenUrl(context)
            .then(
              (value) => log("Link opened"),
            )
            .catchError(
              (error) => log("Error opening link: $error"),
            );

        if (card.destination != null) {
          Future.delayed(const Duration(seconds: 1), () {
            if (card.destination != null) {
              navigateWithAnimation(context, card.destination!);
            }
          });
        }
      },
      child: Container(
        width: isFullWidth ? double.infinity : null,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.neonBlue.withOpacity(0.12),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonBlue.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.neonBlue.withOpacity(0.15),
                        AppColors.neonPurple.withOpacity(0.1),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.neonBlue.withOpacity(0.2),
                    ),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(
                    icon,
                    color: AppColors.neonBlue,
                  ),
                ),
                if (showAdsTag)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.neonPurple.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.neonPurple.withOpacity(0.3),
                      ),
                    ),
                    child: Text('Ad',
                        style: AppTextStyle.normalRegular12
                            .copyWith(color: AppColors.neonPurple)),
                  ),
              ],
            ),
            height10,
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            height05,
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.subTextColor,
                    fontSize: 11,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfessionalCalulatorCard extends StatelessWidget {
  final bool isFullWidth;
  final CalculatorModel card;

  const ProfessionalCalulatorCard({
    super.key,
    required this.card,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.neonPurple.withOpacity(0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonPurple.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.neonPurple.withOpacity(0.15),
                      AppColors.neonBlue.withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.neonPurple.withOpacity(0.2),
                  ),
                ),
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(
                  card.icon,
                  color: AppColors.neonPurple,
                ),
              ),
              if (card.isGame == true)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.neonPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.neonPurple.withOpacity(0.3),
                    ),
                  ),
                  child: Text('Ad',
                      style: AppTextStyle.normalRegular12
                          .copyWith(color: AppColors.neonPurple)),
                ),
            ],
          ),
          height10,
          Text(
            card.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
          ),
          height05,
          Text(
            card.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.subTextColor,
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }
}

Future<void> openLink(String url) async {
  final Uri uri = Uri.parse(url);

  try {
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $url");
    }
  } catch (e) {
    debugPrint("openLink error: $e");
  }
}
