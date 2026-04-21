import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

import 'package:rbx_counter/Provider/ads_provider.dart';
import 'package:rbx_counter/Provider/calculator_provider.dart';
import 'package:rbx_counter/Provider/home_provider.dart';
import 'package:rbx_counter/Provider/quiz_provider.dart';
import 'package:rbx_counter/Provider/splash_provider.dart';
import 'package:rbx_counter/Provider/onboarding_provider.dart';
import 'package:rbx_counter/Provider/spin_wheel_provider.dart';
import 'package:rbx_counter/Provider/wallet_provider.dart';

import 'package:rbx_counter/constants/app_colors.dart';
import 'package:rbx_counter/firebase_options.dart';
import 'package:rbx_counter/helper/notification_service.dart';
import 'package:rbx_counter/helper/background_task_helper.dart';
import 'package:rbx_counter/helper/remote_config_service.dart';
import 'package:rbx_counter/screen/splash_screen.dart';

Future<FirebaseAnalytics> initAnalytics() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  return FirebaseAnalytics.instance;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final analytics = await initAnalytics();

  // Initialize Notifications
  await NotificationService.initialize();
  await BackgroundTaskHelper.initialize();
  await BackgroundTaskHelper.schedulePeriodicTask();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => SpinWheelProvider()),
        ChangeNotifierProvider(create: (_) => CalculatorProvider()),
        ChangeNotifierProvider(create: (_) => AdsProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()),
      ],
      child: MyApp(analytics: analytics),
    ),
  );
}

class MyApp extends StatefulWidget {
  final FirebaseAnalytics analytics;
  const MyApp({super.key, required this.analytics});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FirebaseAnalyticsObserver? observer;

  @override
  void initState() {
    super.initState();
    observer = FirebaseAnalyticsObserver(analytics: widget.analytics);
    Future.microtask(() => RemoteConfigService.initialize(context));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RBX Counter – Robux Calculator',
      theme: AppTheme.theme,
      navigatorObservers: [observer!], // ⭐ Auto Track Screen Navigation
      home: const SplashScreen(),
    );
  }
}
