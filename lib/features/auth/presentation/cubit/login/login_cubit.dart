import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/login/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;

  LoginCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(LoginInitial());

  void reset() {
    emit(LoginInitial());
  }

  Future<void> signIn(
      {required String email, required String password}) async {
    emit(LoginLoading());
    try {
      await _authRepository.signIn(email: email, password: password);
      emit(LoginSuccess());
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      emit(LoginFailure(message));
    }
  }
}