import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:obd_flutter_app/features/auth/data/repositories/firebase_auth_repository_impl.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/forgot_password/forgot_password_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/signup/signup_cubit.dart';
import 'package:obd_flutter_app/features/obd/data/datasources/mock_obd_datasource.dart';
import 'package:obd_flutter_app/features/obd/data/repositories/mock_obd_repository_impl.dart';
import 'package:obd_flutter_app/features/obd/domain/repositories/obd_repository.dart';
import 'package:obd_flutter_app/features/obd/domain/usecases/get_live_readings.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/connection/connection_cubit.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/dashboard/dashboard_cubit.dart';
import 'package:obd_flutter_app/features/settings/presentation/cubit/notifications_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/cubit/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // Core & Global Cubits
  sl.registerLazySingleton(() => ThemeCubit(prefs: sl()));
  sl.registerLazySingleton(() => AuthCubit(authRepository: sl()));
  sl.registerLazySingleton(() => NotificationsCubit(prefs: sl()));

  // Feature Cubits for Screens (Factories)
  sl.registerFactory(() => LoginCubit(authRepository: sl()));
  sl.registerFactory(() => SignupCubit(authRepository: sl()));
  sl.registerFactory(() => ForgotPasswordCubit(authRepository: sl()));
  sl.registerFactory(() => ConnectionCubit(obdRepository: sl()));
  sl.registerFactory(
          () => DashboardCubit(getLiveReadings: sl(), obdRepository: sl()));

  // Repositories & Usecases
  sl.registerLazySingleton<AuthRepository>(
          () => FirebaseAuthRepositoryImpl(firebaseAuth: sl()));
  sl.registerLazySingleton(() => GetLiveReadings(sl()));
  sl.registerLazySingleton<ObdRepository>(
        () => MockObdRepositoryImpl(dataSource: sl()),
  );
  sl.registerLazySingleton<MockObdDataSource>(() => MockObdDataSourceImpl());
}