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
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ChangeNotifierProvider(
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
                    child: _HomeFeatureCard(item: items[i], isFullWidth: true),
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
                    child: _HomeFeatureCard(item: items[i], isFullWidth: false),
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
                    // ===== FIXED (STICKY) HEADER =====
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "RBX CALCULATOR",
                                  maxLines: 2,
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 23,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.6,
                                    fontFamily: 'Inter',
                                    height: 1.1,
                                  ),
                                ),
                                Text(
                                  "ROBOX COUNTER",
                                  style: TextStyle(
                                    color: AppColors.white.withOpacity(0.4),
                                    fontSize: 17,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 1.5,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF181818),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      offset: const Offset(4, 4),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFC9A200)
                                            .withOpacity(0.12),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: const Color(0xFFC9A200)
                                                .withOpacity(0.35),
                                            width: 1.5),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          "R\$",
                                          style: TextStyle(
                                              color: Color(0xFFC9A200),
                                              fontSize: 9,
                                              fontWeight: FontWeight.w900),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      wallet.balance.toString(),
                                      style: const TextStyle(
                                          color: AppColors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              GestureDetector(
                                onTap: () => navigateWithAnimation(
                                    context, const SettingScreen()),
                                child: SvgPicture.asset(
                                  AppIcons.settings,
                                  width: 23,
                                  height: 23,
                                  color: AppColors.white.withOpacity(0.85),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // ===== SCROLLABLE CONTENT =====
                    Expanded(
                      child: CustomScrollView(
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 26),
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

                    const BanerAdsScreen(), // Double Stack: Banner
                  ],
                ),
              );
            },
          );
        },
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
          Container(
            height: isFullWidth ? 120 : 185,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              // GRADIENT SURFACE FOR "PROPER" DEPTH
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF242424), // Lighter top-left
                  Color(0xFF1F1F1F), // Background base
                  Color(0xFF1F1F1F),
                ],
                stops: [0.0, 0.4, 1.0],
              ),
              borderRadius: BorderRadius.circular(20),
              // MICRO-BEZEL (PRO LOOK)
              border: Border.all(
                color: Colors.white.withOpacity(0.04), // Sharp light reflection
                width: 0.35,
              ),
              boxShadow: [
                // Soft Light Glow (Top-Left)
                BoxShadow(
                  color: Colors.white.withOpacity(0.015),
                  offset: const Offset(-8, -8),
                  blurRadius: 20,
                ),
                // Precise Deep Shadow (Bottom-Right)
                BoxShadow(
                  color: Colors.black.withOpacity(0.55),
                  offset: const Offset(10, 10),
                  blurRadius: 30,
                ),
              ],
            ),
            child:
                isFullWidth ? _buildHorizontalLayout() : _buildVerticalLayout(),
          ),

          // Badge at the "Last" (Top Right Corner)
          Positioned(
            top: 18,
            right: 18,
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
        const SizedBox(width: 40), // Space for the badge in Stack
      ],
    );
  }

  Widget _buildIconCircle() {
    return Container(
      width: 60,
      height: 60,
      constraints: const BoxConstraints(maxWidth: 60, maxHeight: 60),
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.04), width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: SvgPicture.asset(
        item.icon,
        color: Colors.white,
      ),
    );
  }

  Widget _buildBadge() {
    if (item.showAdsTag) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFC9A200).withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: const Color(0xFFC9A200).withOpacity(0.4), width: 0.8),
        ),
        child: const Text(
          'AD',
          style: TextStyle(
              color: Color(0xFFC9A200),
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5),
        ),
      );
    } else {
      return Container(
        width: 10,
        height: 10,
        margin: const EdgeInsets.only(top: 10, right: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFC9A200),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                color: const Color(0xFFC9A200).withOpacity(0.4),
                blurRadius: 6,
                spreadRadius: 1),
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
          item.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2),
        ),
        const SizedBox(height: 4),
        Text(
          item.subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              color: AppColors.subTextColor.withOpacity(0.4),
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 1.2),
        ),
      ],
    );
  }
}
