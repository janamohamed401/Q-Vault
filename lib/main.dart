import 'package:flutter/material.dart';
import 'package:q_vault/features/device/ui/tabs/encrypt.dart';
import 'package:q_vault/features/device/ui/tabs/fake_mode.dart';
import 'package:q_vault/features/device/ui/tabs/hardware_key.dart';
import 'package:q_vault/features/device/ui/tabs/kill_switch.dart';
import 'package:q_vault/features/device/ui/tabs/recovery.dart';
import 'package:q_vault/features/device/ui/tabs/status.dart';

import 'features/Onboarding Screen/ui/on_boarding_screen.dart';
import 'features/Splash Screen/ui/splash_screen.dart';

import 'features/device/ui/Home Screen/home_screen.dart';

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
        Encrypt.routeName: (context) => const Encrypt(),
        HardwareKey.routeName: (context) => const HardwareKey(),
        FakeMode.routeName: (context) => const FakeMode(),
        KillSwitch.routeName: (context) => const KillSwitch(),
        Recovery.routeName: (context) => const Recovery(),
        Status.routeName: (context) => const Status(),

        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        OnBoardingScreen.routeName: (context) => const OnBoardingScreen(),
      },
    );
  }
}
