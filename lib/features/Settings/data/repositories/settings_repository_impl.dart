import 'package:dartz/dartz.dart';
import 'package:easacc_task/features/Settings/data/models/network_device_model.dart';
import '../../../../core/error/failures.dart';
import '../datasources/settings_local_datasource.dart';

class SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  SettingsRepository({required this.localDataSource});

  Future<Either<Failure, void>> saveUrl(String url) async {
    try {
      await localDataSource.saveUrl(url);
      return const Right(null);
    } catch (e) {
      return Left(StorageFailure('Failed to save URL. Please try again.'));
    }
  }

  Future<Either<Failure, String>> getUrl() async {
    try {
      final url = await localDataSource.getUrl();
      return Right(url);
    } catch (e) {
      return Left(StorageFailure('Failed to load URL. Please try again.'));
    }
  }

  Future<Either<Failure, List<NetworkDeviceModel>>> getNetworkDevices() async {
    try {
      final devices = await localDataSource.getNetworkDevices();
      return Right(devices);
    } catch (e) {
      return Left(
        NetworkFailure(
          'Failed to discover network devices. Please check permissions.',
        ),
      );
    }
  }
}
