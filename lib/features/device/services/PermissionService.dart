import 'dart:io';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {

  static Future<bool> checkPermissions() async {

    if (!await FlutterBluePlus.isSupported) {
      return false;
    }

    final scan = await Permission.bluetoothScan.request();
    final connect = await Permission.bluetoothConnect.request();

    PermissionStatus location = PermissionStatus.granted;

    if (Platform.isAndroid) {
      location = await Permission.locationWhenInUse.request();
    }

    if (scan.isPermanentlyDenied ||
        connect.isPermanentlyDenied ||
        location.isPermanentlyDenied) {
      return false;
    }

    if (!scan.isGranted || !connect.isGranted) {
      return false;
    }

    if (Platform.isAndroid && !location.isGranted) {
      return false;
    }

    final state = FlutterBluePlus.adapterStateNow;

    if (state != BluetoothAdapterState.on) {
      try {
        await FlutterBluePlus.turnOn();
      } catch (_) {
      }
    }

    return true;
  }
}