import 'package:easacc_task/features/Settings/data/repositories/settings_repository_impl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository settingsRepository;

  SettingsBloc({required this.settingsRepository}) : super(SettingsInitial()) {
    on<LoadSettingsEvent>(_onLoadSettings);
    on<SaveUrlEvent>(_onSaveUrl);
    on<LoadNetworkDevicesEvent>(_onLoadNetworkDevices);
  }

  Future<void> _onLoadSettings(
    LoadSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(SettingsLoading());

    final urlResult = await settingsRepository.getUrl();
    final devicesResult = await settingsRepository.getNetworkDevices();

    urlResult.fold((failure) => emit(SettingsError(failure.message)), (url) {
      devicesResult.fold(
        (failure) => emit(SettingsLoaded(url: url, devices: [])),
        (devices) => emit(SettingsLoaded(url: url, devices: devices)),
      );
    });
  }

  Future<void> _onSaveUrl(
    SaveUrlEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is! SettingsLoaded) {
      emit(SettingsError('Settings not loaded. Please refresh the page.'));
      return;
    }

    final currentState = state as SettingsLoaded;
    final result = await settingsRepository.saveUrl(event.url);

    result.fold(
      (failure) => emit(SettingsError(failure.message)),
      (_) => emit(currentState.copyWith(url: event.url)),
    );
  }

  Future<void> _onLoadNetworkDevices(
    LoadNetworkDevicesEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is! SettingsLoaded) {
      emit(SettingsError('Settings not loaded. Please refresh the page.'));
      return;
    }

    final currentState = state as SettingsLoaded;
    final result = await settingsRepository.getNetworkDevices();

    result.fold(
      (failure) => emit(SettingsError(failure.message)),
      (devices) => emit(currentState.copyWith(devices: devices)),
    );
  }
}
