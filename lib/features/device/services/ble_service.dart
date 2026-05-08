import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleService {
  BluetoothDevice? device;
  BluetoothCharacteristic? characteristic;

  StreamSubscription<List<ScanResult>>? _scanSub;
  StreamSubscription<BluetoothConnectionState>? _connSub;

  bool _connecting = false;
  bool _scanning = false;
  bool _found = false;
//esp name
  static const String targetName = "QVault_ESP";

  Future<void> startAutoScan({
    required Function() onConnected,
    required Function() onDisconnected,
    Function(String error)? onError,
  }) async {

    if (_scanning || _connecting) return;

    await stop();

    _scanning = true;
    _found = false;

    try {

      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 999),
      );

      _scanSub = FlutterBluePlus.scanResults.listen((results) async {
        if (!_scanning || _connecting || _found) return;

        for (final r in results) {
          print("NAME DEBUG => adv: ${r.advertisementData.advName}, device: ${r.device.platformName}");

          final name = (r.advertisementData.advName.isNotEmpty)
              ? r.advertisementData.advName
              : r.device.platformName;

          if (r.rssi < -80) continue;

          if (name.trim().toLowerCase() == targetName.toLowerCase()) {

            _found = true;
            _connecting = true;
            _scanning = false;

            await FlutterBluePlus.stopScan();
            await _scanSub?.cancel();
            _scanSub = null;

            device = r.device;

            try {
              if (!(await device!.isConnected)) {
                await device!.connect(
                  timeout: const Duration(seconds: 8),
                  autoConnect: false,
                );
              }

              _listenConnection(onDisconnected);

              final ok = await _discover();
              if (!ok) throw Exception("No writable characteristic found");

              onConnected();

            } catch (e) {
              _reset();
              onError?.call(e.toString());
            }

            _connecting = false;
            return;
          }
        }
      });

    } catch (e) {
      _reset();
      onError?.call(e.toString());
    }
  }

  void _listenConnection(Function() onDisconnected) {
    _connSub?.cancel();

    _connSub = device!.connectionState.listen((state) {
      if (state == BluetoothConnectionState.disconnected) {
        _reset();
        onDisconnected();
      }
    });
  }

  Future<bool> _discover() async {
    final services = await device!.discoverServices();

    for (final s in services) {
      for (final c in s.characteristics) {
        if (c.properties.write || c.properties.writeWithoutResponse) {
          characteristic = c;
          return true;
        }
      }
    }
    return false;
  }

  Future<void> send(String cmd) async {
    if (characteristic == null || device == null) return;
    if (!(await device!.isConnected)) return;

    await characteristic!.write(
      cmd.codeUnits,
      withoutResponse: true,
    );
  }

  Future<void> stop() async {
    _scanning = false;
    _found = false;

    await _scanSub?.cancel();
    await FlutterBluePlus.stopScan();
    _scanSub = null;
  }

  void _reset() {
    device = null;
    characteristic = null;
    _connecting = false;
    _scanning = false;
    _found = false;
  }

  Future<void> dispose() async {
    await stop();
    await _connSub?.cancel();

    if (device != null) {
      await device!.disconnect();
    }

    _reset();
  }
}