import 'package:flutter/foundation.dart';
import 'package:q_vault/features/device/contoller/BleState.dart';
import 'package:q_vault/features/device/services/PermissionService.dart';
import 'package:q_vault/features/device/services/ble_service.dart';

class BleController extends ChangeNotifier {
  final BleService service = BleService();

  BleState state = BleState.idle;

  String? error;

  bool _initialized = false;
  bool _restarting = false;

  void _setState(BleState s) {
    state = s;
    notifyListeners();
  }

  bool get connected => state == BleState.connected;

  bool get loading =>
      state == BleState.scanning ||
          state == BleState.connecting ||
          state == BleState.reconnecting;

  Future<void> init({Function(String msg)? onLog}) async {
    if (_initialized && state != BleState.error) return;

    _initialized = true;

    final ok = await PermissionService.checkPermissions();

    if (!ok) {
      error = "Permission denied";
      _setState(BleState.error);
      onLog?.call("❌ Permission denied");
      return;
    }

    _start(onLog);
  }

  void _start(Function(String)? onLog) {
    _setState(BleState.scanning);

    service.startAutoScan(
      onConnected: () {
        _restarting = false;
        _setState(BleState.connected);
        onLog?.call("✅ Connected");
      },
      onDisconnected: () {
        _autoRecover(onLog);
      },
      onError: (e) {
        error = e;
        _setState(BleState.error);
        onLog?.call("❌ $e");
      },
    );
  }

  Future<void> _autoRecover(Function(String)? onLog) async {
    if (_restarting) return;

    _restarting = true;

    _setState(BleState.reconnecting);

    await Future.delayed(const Duration(seconds: 3));

    _restarting = false;

    _start(onLog);
  }

  Future<void> unlock() async {
    if (!connected) return;
    await service.send("UNLOCK");
  }

  Future<void> reset() async {
    if (!connected) return;
    await service.send("RESET");
  }

  Future<void> forceRestart({Function(String)? onLog}) async {
    _initialized = false;
    _restarting = false;

    await service.stop();
    await init(onLog: onLog);
  }

  @override
  void dispose() {
    service.dispose();
    super.dispose();
  }
}