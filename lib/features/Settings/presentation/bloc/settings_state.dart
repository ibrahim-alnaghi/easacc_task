import 'package:easacc_task/features/Settings/data/models/network_device_model.dart';
import 'package:equatable/equatable.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsLoaded extends SettingsState {
  final String url;
  final List<NetworkDeviceModel> devices;

  const SettingsLoaded({required this.url, required this.devices});

  @override
  List<Object?> get props => [url, devices];

  SettingsLoaded copyWith({String? url, List<NetworkDeviceModel>? devices}) {
    return SettingsLoaded(
      url: url ?? this.url,
      devices: devices ?? this.devices,
    );
  }
}

class SettingsError extends SettingsState {
  final String message;

  const SettingsError(this.message);

  @override
  List<Object?> get props => [message];
}
