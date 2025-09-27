import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/features/auth/domain/entities/app_user.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  StreamSubscription<AppUser?>? _userSubscription;

  AuthCubit({required this.authRepository}) : super(AuthInitial());

  void checkAuthStatus() {
    final currentUser = authRepository.currentUser;
    if (currentUser != null) {
      emit(Authenticated(currentUser));
    } else {
      emit(Unauthenticated());
    }
    _userSubscription?.cancel();
    _userSubscription = authRepository.user.listen((authUser) {
      final user = authUser;
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });
  }

  Future<void> reloadUser() async {
    await authRepository.reloadUser();
  }

  Future<void> sendVerificationEmail() async {
    try {
      await authRepository.sendEmailVerification();
    } catch (e) {
      print('Error sending verification email: $e');
    }
  }

  Future<void> signOut() async {
    await authRepository.signOut();
  }

  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}