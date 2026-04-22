import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Provider/ads_provider.dart';

class RemoteConfigService {
  /// Initialize Remote Config + Save result in Provider
  static Future<void> initialize(BuildContext context) async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;

      await remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(seconds: 0), // 🔥 important
        ),
      );

      await remoteConfig.setDefaults({
        "is_ads_show": true,
        "app_url": "https://google.com",
        "show_notifications": true,
      });

      await remoteConfig.fetchAndActivate();

      bool isAdsShow = remoteConfig.getBool("is_ads_show");
      Provider.of<AdsProvider>(context, listen: false)
          .setIsAdsShow(isAdsShow);

      debugPrint("🔥 RemoteConfig Updated: is_ads_show = $isAdsShow");
    } catch (e) {
      debugPrint("RemoteConfig Init Error: $e");
    }
  }

  /// Static helper for background tasks or direct access
  static bool getShowNotifications() {
    return FirebaseRemoteConfig.instance.getBool("show_notifications");
  }
}

/// 🔹 Open URL ONLY if adsEnabled = true
Future<void> checkAdsAndOpenUrl(BuildContext context) async {
  try {
    final remoteConfig = FirebaseRemoteConfig.instance;
    bool isAdsShow =
        Provider.of<AdsProvider>(context, listen: false).isAdsShow;

    if (!isAdsShow) {
      debugPrint("🚫 Ads OFF → URL Not Allowed");
      return;
    }

    String url = remoteConfig.getString("app_url");
    debugPrint("🌍 Opening URL: $url");

    final uri = Uri.parse(url);

    if (!await canLaunchUrl(uri)) {
      debugPrint("❌ Cannot open URL: $url");
      return;
    }

    await launchUrl(
      uri,
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: const WebViewConfiguration(
        enableJavaScript: true,
        enableDomStorage: true,
      ),
    );
  } catch (e) {
    debugPrint("Open URL Error: $e");
  }
}
