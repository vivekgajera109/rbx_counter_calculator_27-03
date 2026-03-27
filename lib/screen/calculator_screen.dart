// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rbx_counter/Provider/calculator_provider.dart';
import 'package:rbx_counter/common/Ads/ads_card.dart';
import 'package:rbx_counter/common/common_app_bar/common_app_bar.dart';
import 'package:rbx_counter/common/common_button/common_button.dart';
import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';

class CalculatorScreen extends StatefulWidget {
  final CalculatorModel model;

  const CalculatorScreen({super.key, required this.model});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController controller = TextEditingController();
  double? result;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CalculatorProvider>();

    return Scaffold(
      bottomNavigationBar: NativeAdsScreen(),
      appBar: CommonAppBar(title: widget.model.title, showBackButton: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Enter your ${widget.model.from}",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.subTextColor,
                    ),
              ),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.white, fontSize: 16),
                decoration: InputDecoration(
                  labelText: "Enter ${widget.model.from}",
                  prefixIcon: Icon(
                    Icons.calculate_outlined,
                    color: AppColors.neonBlue.withOpacity(0.6),
                  ),
                ),
              ),
              CommonOutlineButton(
                onTap: () {
                  final value = double.tryParse(controller.text) ?? 0.0;
                  setState(() {
                    result = provider.convert(value, widget.model);
                  });
                },
                title: 'Convert to ${widget.model.to}',
              ),
              if (result != null)
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.neonGreen.withOpacity(0.2),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.neonGreen.withOpacity(0.08),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    spacing: 12,
                    children: [
                      Text(
                        "Converted ${widget.model.to} Amount",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.subTextColor,
                                ),
                      ),
                      Text(
                        "${result?.toDouble()} ${widget.model.to}",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              color: AppColors.neonGreen,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      CommonOutlineButton(
                        onTap: () async {
                          await checkAdsAndOpenUrl(context)
                              .then(
                                (value) => log("Link opened"),
                              )
                              .catchError(
                                (error) =>
                                    log("Error opening link: $error"),
                              );
                          Future.delayed(const Duration(seconds: 1), () {
                            setState(() {
                              result = null;
                              controller.clear();
                              Navigator.pop(context);
                            });
                          });
                        },
                        title: 'Done',
                      ),
                    ],
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}
