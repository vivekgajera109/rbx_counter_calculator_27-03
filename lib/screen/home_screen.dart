// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/constants/app_icons.dart';
import 'package:rbx_counter/helper/navigation_helper/navigation_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/model/card_model.dart';
import 'package:rbx_counter/Provider/home_provider.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';
import 'package:rbx_counter/screen/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Deep black for better contrast
      body: Stack(
        children: [
          // 1. Premium Background Layer (Mesh Ambient)
          const _PremiumBackground(),

          // 2. Main Content
          ChangeNotifierProvider(
            create: (_) => HomeProvider(),
            builder: (context, child) {
              return Consumer2<HomeProvider, WalletProvider>(
                builder: (context, provider, wallet, child) {
                  final List<Widget> listWidgets = [];
                  final List<CardModel> items = provider.items;

                  int i = 0;
                  while (i < items.length) {
                    final bool isFullWidthItem =
                        items[i].title == "Lucky Spin Wheel" ||
                            items[i].title == "All Calculator";

                    if (isFullWidthItem) {
                      listWidgets.add(Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child:
                            _HomeFeatureCard(item: items[i], isFullWidth: true),
                      ));
                      i++;
                    } else if (i + 1 < items.length &&
                        items[i + 1].title != "Lucky Spin Wheel" &&
                        items[i + 1].title != "All Calculator") {
                      listWidgets
                          .add(_buildCardPair(context, items[i], items[i + 1]));
                      i += 2;
                    } else {
                      listWidgets.add(Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child:
                            _HomeFeatureCard(item: items[i], isFullWidth: false),
                      ));
                      i++;
                    }
                  }

                  listWidgets.insert(
                      4,
                      const Padding(
                        padding: EdgeInsets.only(top: 12, bottom: 24),
                        child: NativeAdsScreen(),
                      ));

                  listWidgets.add(const Padding(
                    padding: EdgeInsets.only(top: 12, bottom: 40),
                    child: NativeAdsScreen(),
                  ));

                  return SafeArea(
                    child: Column(
                      children: [
                        // ===== PREMIUM FIXED HEADER =====
                        _buildHeader(context, wallet),

                        // ===== SCROLLABLE CONTENT =====
                        Expanded(
                          child: CustomScrollView(
                            physics: const BouncingScrollPhysics(),
                            slivers: [
                              SliverPadding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 10, 20, 26),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                      if (index < listWidgets.length) {
                                        return listWidgets[index];
                                      }
                                      return null;
                                    },
                                    childCount: listWidgets.length,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const BanerAdsScreen(),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WalletProvider wallet) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.white, Color(0xFFE0E0E0)],
                  ).createShader(bounds),
                  child: const Text(
                    "RBX COUNTER",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.0,
                      fontFamily: 'Inter',
                      height: 1.1,
                    ),
                  ),
                ),
                Text(
                  "INTEL ENGINE ACTIVE",
                  style: TextStyle(
                    color: AppColors.neonBlue.withOpacity(0.5),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 3.5,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Premium Balance Card
          _BalanceCard(balance: wallet.balance),
          const SizedBox(width: 14),
          // Modern Settings Icon
          GestureDetector(
            onTap: () => navigateWithAnimation(context, const SettingScreen()),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: SvgPicture.asset(
                AppIcons.settings,
                width: 20,
                height: 20,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardPair(BuildContext context, CardModel left, CardModel right) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          Expanded(child: _HomeFeatureCard(item: left)),
          const SizedBox(width: 20),
          Expanded(child: _HomeFeatureCard(item: right)),
        ],
      ),
    );
  }
}

class _PremiumBackground extends StatelessWidget {
  const _PremiumBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base dark gradient
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: 1.5,
              colors: [Color(0xFF1A1A1A), Colors.black],
            ),
          ),
        ),
        // Subtle ambient glows
        Positioned(
          top: -150,
          left: -100,
          child: _AmbientGlow(color: AppColors.neonBlue.withOpacity(0.03)),
        ),
        Positioned(
          bottom: 100,
          right: -150,
          child: _AmbientGlow(color: AppColors.neonPurple.withOpacity(0.02)),
        ),
      ],
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  final Color color;
  const _AmbientGlow({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 100,
            spreadRadius: 50,
          ),
        ],
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final int balance;
  const _BalanceCard({required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 18, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonBlue.withOpacity(0.05),
            blurRadius: 15,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.neonBlue, AppColors.neonPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.neonBlue.withOpacity(0.4),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                "R",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            balance.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeFeatureCard extends StatelessWidget {
  final CardModel item;
  final bool isFullWidth;

  const _HomeFeatureCard({
    required this.item,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await checkAdsAndOpenUrl(context);
        if (item.destination != null) {
          Future.delayed(const Duration(milliseconds: 100), () {
            if (item.destination != null) {
              navigateWithAnimation(context, item.destination!);
            }
          });
        }
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: isFullWidth ? 120 : 185,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF222222),
                  const Color(0xFF181818),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withOpacity(0.06),
                width: 0.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  offset: const Offset(0, 15),
                  blurRadius: 30,
                  spreadRadius: -10,
                ),
              ],
            ),
            child:
                isFullWidth ? _buildHorizontalLayout() : _buildVerticalLayout(),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: _buildBadge(),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildIconCircle(),
        const Spacer(),
        _buildTextContent(),
      ],
    );
  }

  Widget _buildHorizontalLayout() {
    return Row(
      children: [
        _buildIconCircle(),
        const SizedBox(width: 20),
        Expanded(child: _buildTextContent()),
      ],
    );
  }

  Widget _buildIconCircle() {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.04), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: SvgPicture.asset(
        item.icon,
        color: Colors.white.withOpacity(0.9),
      ),
    );
  }

  Widget _buildBadge() {
    if (item.showAdsTag) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.neonPurple.withOpacity(0.15),
              AppColors.neonPurple.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: AppColors.neonPurple.withOpacity(0.3), width: 0.8),
        ),
        child: const Text(
          'PRO',
          style: TextStyle(
              color: AppColors.neonPurple,
              fontSize: 8,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.0),
        ),
      );
    } else {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: AppColors.neonPurple,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.neonPurple.withOpacity(0.6),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
      );
    }
  }

  Widget _buildTextContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5),
        ),
        const SizedBox(height: 6),
        Text(
          item.subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              color: Colors.white.withOpacity(0.35),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
              height: 1.3),
        ),
      ],
    );
  }
}
