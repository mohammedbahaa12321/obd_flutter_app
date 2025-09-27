import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/signup/signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthRepository _authRepository;

  SignupCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(SignupInitial());

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    emit(SignupLoading());
    try {
      await _authRepository.signUp(
          email: email, password: password, fullName: fullName);
      emit(SignupSuccess());
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      emit(SignupFailure(message));
    }
  }
}