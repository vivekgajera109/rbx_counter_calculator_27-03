// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;

  const CommonAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top, bottom: 0),
      // Massive premium top HUD styling
      decoration: BoxDecoration(
        color: AppColors.background,
        image: DecorationImage(
          image: const AssetImage('assets/icons/app_logo.png'), 
          opacity: 0.03, // subtle watermark
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonBlue.withOpacity(0.08),
            offset: const Offset(0, 8),
            blurRadius: 30,
          ),
          BoxShadow(
            color: AppColors.neonGreen.withOpacity(0.03),
            offset: const Offset(0, 4),
            blurRadius: 10,
          ),
        ],
        border: Border(
          bottom: BorderSide(
            color: AppColors.neonBlue.withOpacity(0.2),
            width: 1.5,
          ),
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Soft bottom inner glow
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 15,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.neonBlue.withOpacity(0.15),
                    Colors.transparent,
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Premium Back button
                if (showBackButton)
                  GestureDetector(
                    onTap: () async {
                      await checkAdsAndOpenUrl(context);
                      Future.delayed(const Duration(milliseconds: 300), () {
                        Navigator.of(context).pop();
                      });
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.neonBlue.withOpacity(0.15),
                            AppColors.neonBlue.withOpacity(0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.neonBlue.withOpacity(0.3),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonBlue.withOpacity(0.2),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.neonBlue,
                          size: 20,
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 44),
                  
                const SizedBox(width: 16),
                
                // Centered Glowing Title
                Expanded(
                  child: Center(
                    child: Transform.translate(
                      offset: showBackButton ? const Offset(-30, 0) : const Offset(-22, 0), // compensate for left button to keep true center
                      child: Text(
                        title.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                          fontFamily: "Inter",
                          shadows: [
                            Shadow(
                              color: AppColors.neonBlue,
                              blurRadius: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Actions area (Settings button, etc.)
                if (actions != null) 
                  ...actions!
                else 
                  const SizedBox(width: 44), // Maintain balance
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(68);
}
