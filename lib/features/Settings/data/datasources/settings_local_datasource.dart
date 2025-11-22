import 'package:shared_preferences/shared_preferences.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/permission_service.dart';
import '../models/network_device_model.dart';

abstract class SettingsLocalDataSource {
  Future<void> saveUrl(String url);
  Future<String> getUrl();
  Future<List<NetworkDeviceModel>> getNetworkDevices();
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final SharedPreferences sharedPreferences;
  final NetworkInfo networkInfo;
  final PermissionService permissionService;

  SettingsLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.networkInfo,
    required this.permissionService,
  });

  @override
  Future<void> saveUrl(String url) async {
    try {
      await sharedPreferences.setString(AppConstants.urlKey, url);
    } catch (e) {
      throw Exception('Failed to save URL: $e');
    }
  }

  @override
  Future<String> getUrl() async {
    try {
      final url = sharedPreferences.getString(AppConstants.urlKey);
      return url ?? AppConstants.defaultUrl;
    } catch (e) {
      throw Exception('Failed to get URL: $e');
    }
  }

  @override
  Future<List<NetworkDeviceModel>> getNetworkDevices() async {
    try {
      final List<NetworkDeviceModel> devices = [];

      // Request permissions first
      final hasPermission = await permissionService
          .requestAllNetworkPermissions();

      if (!hasPermission) {
        throw Exception(
          'Permissions required to discover devices. Please grant location and Bluetooth permissions.',
        );
      }

      // Get WiFi information
      try {
        final wifiName = await networkInfo.getWifiName();
        final wifiBSSID = await networkInfo.getWifiBSSID();
        final wifiIP = await networkInfo.getWifiIP();

        if (wifiName != null && wifiName.isNotEmpty) {
          devices.add(
            NetworkDeviceModel(
              id: wifiBSSID ?? 'wifi_${DateTime.now().millisecondsSinceEpoch}',
              name: wifiName.replaceAll('"', ''),
              type: 'WiFi Network',
              ipAddress: wifiIP,
            ),
          );
        }
      } catch (e) {
        // WiFi info might fail, continue to Bluetooth
      }

      // Get Bluetooth paired devices only
      try {
        // Check if Bluetooth is available and turned on
        final adapterState = await FlutterBluePlus.adapterState.first;

        if (adapterState == BluetoothAdapterState.on) {
          // Get paired/bonded devices only
          final bondedDevices = await FlutterBluePlus.bondedDevices;

          for (final device in bondedDevices) {
            final deviceName = device.platformName.isNotEmpty
                ? device.platformName
                : 'Unknown Device';

            devices.add(
              NetworkDeviceModel(
                id: device.remoteId.toString(),
                name: deviceName,
                type: 'Bluetooth (Paired)',
                ipAddress: device.remoteId.toString(),
              ),
            );
          }
        }
      } catch (e) {
        // Bluetooth might fail, that's ok
      }

      return devices;
    } catch (e) {
      throw Exception('Failed to get network devices: $e');
    }
  }
}
