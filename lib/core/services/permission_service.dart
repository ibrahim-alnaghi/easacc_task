import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted || status.isLimited;
  }

  Future<bool> requestBluetoothPermissions() async {
    if (Platform.isAndroid) {
      try {
        // Android 12+ (API 31+) requires specific Bluetooth permissions
        final bluetoothScan = await Permission.bluetoothScan.request();
        final bluetoothConnect = await Permission.bluetoothConnect.request();
        return bluetoothScan.isGranted && bluetoothConnect.isGranted;
      } catch (e) {
        // Fallback for older Android versions
        try {
          final bluetooth = await Permission.bluetooth.request();
          return bluetooth.isGranted;
        } catch (e) {
          return true;
        }
      }
    } else if (Platform.isIOS) {
      final bluetooth = await Permission.bluetooth.request();
      return bluetooth.isGranted;
    }
    return true;
  }

  Future<bool> requestNearbyDevicesPermission() async {
    // Only request on Android 13+ (API 33+)
    if (Platform.isAndroid) {
      try {
        final status = await Permission.nearbyWifiDevices.request();
        return status.isGranted;
      } catch (e) {
        // Permission not available on this platform version
        return true;
      }
    }
    return true;
  }

  Future<bool> requestAllNetworkPermissions() async {
    final locationGranted = await requestLocationPermission();
    final bluetoothGranted = await requestBluetoothPermissions();

    if (Platform.isAndroid) {
      final nearbyGranted = await requestNearbyDevicesPermission();
      return locationGranted && bluetoothGranted && nearbyGranted;
    }

    return locationGranted && bluetoothGranted;
  }

  Future<bool> checkLocationPermission() async {
    final status = await Permission.location.status;
    return status.isGranted || status.isLimited;
  }

  Future<bool> checkBluetoothPermission() async {
    if (Platform.isAndroid) {
      try {
        final status = await Permission.bluetoothScan.status;
        return status.isGranted;
      } catch (e) {
        final status = await Permission.bluetooth.status;
        return status.isGranted;
      }
    } else {
      final status = await Permission.bluetooth.status;
      return status.isGranted;
    }
  }
}
