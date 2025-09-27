import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/core/di/injector.dart' as di;
import 'package:obd_flutter_app/core/theme/app_colors.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/forgot_password/forgot_password_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/signup/signup_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/connection/connection_cubit.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/dashboard/dashboard_cubit.dart';
import 'package:obd_flutter_app/features/settings/presentation/cubit/notifications_cubit.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<AuthCubit>()..checkAuthStatus()),
        BlocProvider(create: (context) => di.sl<ThemeCubit>()),
        BlocProvider(create: (context) => di.sl<NotificationsCubit>()),
        BlocProvider(create: (context) => di.sl<LoginCubit>()),
        BlocProvider(create: (context) => di.sl<SignupCubit>()),
        BlocProvider(create: (context) => di.sl<ForgotPasswordCubit>()),
        BlocProvider(create: (context) => di.sl<ConnectionCubit>()),
        BlocProvider(create: (context) => di.sl<DashboardCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'OBD App',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const AuthWrapper(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}