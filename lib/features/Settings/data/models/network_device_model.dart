class NetworkDeviceModel {
  final String id;
  final String name;
  final String type;
  final String? ipAddress;

  const NetworkDeviceModel({
    required this.id,
    required this.name,
    required this.type,
    this.ipAddress,
  });
}
