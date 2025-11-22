import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../../../../core/theme/app_theme.dart';
import 'settings_device_tile.dart';

class SettingsDevicesCard extends StatelessWidget {
  final List<dynamic> devices;
  final String? selectedDeviceId;
  final Function(String?) onDeviceSelected;

  const SettingsDevicesCard({
    super.key,
    required this.devices,
    required this.selectedDeviceId,
    required this.onDeviceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.devices_rounded,
                    color: AppTheme.accentColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Devices',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Paired Bluetooth & WiFi devices',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh_rounded),
                  tooltip: 'Refresh devices',
                  onPressed: () {
                    context.read<SettingsBloc>().add(LoadNetworkDevicesEvent());
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (devices.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.devices_other_rounded,
                        size: 64,
                        color: Colors.grey.withValues(alpha: 0.3),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No devices found',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: devices.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final device = devices[index];
                  final isSelected = selectedDeviceId == device.id;

                  return SettingsDeviceTile(
                    device: device,
                    isSelected: isSelected,
                    onTap: () {
                      onDeviceSelected(isSelected ? null : device.id);
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
