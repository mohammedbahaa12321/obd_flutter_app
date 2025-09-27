import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/auth/auth_state.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/screens/login_screen.dart';
import 'package:obd_flutter_app/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/connection/connection_cubit.dart';
import 'package:obd_flutter_app/features/obd/presentation/cubit/dashboard/dashboard_cubit.dart';
import 'package:obd_flutter_app/features/obd/presentation/screens/connection_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          context.read<LoginCubit>().reset();
          context.read<ConnectionCubit>().reset();
          context.read<DashboardCubit>().reset();
        }
      },
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is Authenticated) {
            if (state.user.isEmailVerified) {
              return const ConnectionScreen();
            } else {
              return const VerifyEmailScreen();
            }
          }
          if (state is Unauthenticated) {
            return const LoginScreen();
          }
          return const Scaffold(
            backgroundColor: Color(0xFF101622),
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}