import 'package:easacc_task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:easacc_task/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:easacc_task/features/auth/data/repositories/auth_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/Settings/data/datasources/settings_local_datasource.dart';
import '../../features/Settings/data/repositories/settings_repository_impl.dart';
import '../../features/Settings/presentation/bloc/settings_bloc.dart';
import '../services/permission_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Auth
  // Bloc
  sl.registerFactory(() => AuthBloc(authRepository: sl()));

  // Repository
  sl.registerLazySingleton(() => AuthRepository(remoteDataSource: sl()));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      googleSignIn: sl(),
      facebookAuth: sl(),
    ),
  );

  // Features - Settings
  // Bloc
  sl.registerFactory(() => SettingsBloc(settingsRepository: sl()));

  // Repository
  sl.registerLazySingleton(() => SettingsRepository(localDataSource: sl()));

  // Data sources
  sl.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(
      sharedPreferences: sl(),
      networkInfo: sl(),
      permissionService: sl(),
    ),
  );

  // Core Services
  sl.registerLazySingleton(() => PermissionService());

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  final googleSignIn = GoogleSignIn.instance;
  await googleSignIn.initialize();
  sl.registerLazySingleton(() => googleSignIn);

  sl.registerLazySingleton(() => FacebookAuth.instance);

  sl.registerLazySingleton(() => FirebaseAuth.instance);

  sl.registerLazySingleton(() => NetworkInfo());
}
