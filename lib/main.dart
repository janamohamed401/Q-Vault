import 'package:flutter/material.dart';

import 'features/Splash Screen/ui/splash_screen.dart';
import 'features/device/ui/Home Screen/home_screen.dart';
import 'features/Onboarding Screen/ui/on_boarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const SplashScreen(),

      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        OnBoardingScreen.routeName: (_) => const OnBoardingScreen(),
      },
    );
  }
}