import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SettingsDeviceTile extends StatelessWidget {
  final dynamic device;
  final bool isSelected;
  final VoidCallback onTap;

  const SettingsDeviceTile({
    super.key,
    required this.device,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconData = _getDeviceIcon(device.type);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withValues(alpha: 0.05)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconData['color'].withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                iconData['icon'],
                color: iconData['color'],
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    device.name,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 15,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${device.type}${device.ipAddress != null ? ' • ${device.ipAddress}' : ''}',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppTheme.successColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getDeviceIcon(String deviceType) {
    if (deviceType.contains('WiFi')) {
      return {
        'icon': Icons.wifi_rounded,
        'color': AppTheme.primaryColor,
      };
    } else if (deviceType.contains('Bluetooth')) {
      return {
        'icon': Icons.bluetooth_rounded,
        'color': AppTheme.accentColor,
      };
    } else {
      return {
        'icon': Icons.phone_android_rounded,
        'color': AppTheme.secondaryColor,
      };
    }
  }
}
