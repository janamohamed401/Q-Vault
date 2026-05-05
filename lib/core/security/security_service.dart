import 'package:flutter/material.dart';

class SecurityService {
  SecurityService._internal();

  static final SecurityService instance = SecurityService._internal();

  factory SecurityService() => instance;

  // 🔥 ده المهم الجديد
  ValueNotifier<int> stateNotifier = ValueNotifier(0);

  bool isLocked = false;
  bool fakeMode = false;

  void enableKillSwitch() {
    isLocked = true;
    stateNotifier.value++; // 👈 ينبه أي حد بيستخدمه
  }

  void disableKillSwitch() {
    isLocked = false;
    stateNotifier.value++;
  }

  void enableFakeMode() {
    fakeMode = true;
    stateNotifier.value++;
  }

  String getStatus() {
    if (isLocked) return "LOCKED";
    if (fakeMode) return "FAKE MODE";
    return "SAFE";
  }
}