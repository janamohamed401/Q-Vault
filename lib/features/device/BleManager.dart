import 'dart:async';

import 'package:q_vault/features/device/services/ble_service.dart';

class BleManager {
  BleManager._();
  static final BleManager instance = BleManager._();

  final BleService _service = BleService();

  bool connected = false;
  bool scanning = false;
  bool _running = false;

  final StreamController<String> logs = StreamController.broadcast();

  Future<void> start() async {
    if (_running) return;
    _running = true;

    logs.add("🚀 BLE SYSTEM STARTED");

    _autoLoop();
  }

  void stop() {
    _running = false;
    scanning = false;
  }

  Future<void> _autoLoop() async {
    int retry = 0;

    while (_running) {

      if (!connected && !scanning) {
        scanning = true;

        logs.add("📡 Auto scanning...");

        try {
          await _service.startAutoScan(
            onConnected: () {
              connected = true;
              scanning = false;
              retry = 0;
              logs.add("✅ Connected");
            },
            onDisconnected: () {
              connected = false;
              scanning = false;
              logs.add("⚠️ Disconnected");
            },
            onError: (e) {
              connected = false;
              scanning = false;
              logs.add("❌ Error: $e");
            },
          );
        } catch (e) {
          scanning = false;
          logs.add("❌ Scan crash: $e");
        }

        retry++;
        final delay = Duration(
          seconds: (retry * 2).clamp(2, 30),
        );

        await Future.delayed(delay);
      }

      await Future.delayed(const Duration(seconds: 1));
    }
  }

  Future<void> sendUnlock() => _service.send("UNLOCK");
  Future<void> sendReset() => _service.send("RESET");
}