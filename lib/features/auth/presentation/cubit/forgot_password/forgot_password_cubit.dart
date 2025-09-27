import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/forgot_password/forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final AuthRepository _authRepository;

  ForgotPasswordCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(ForgotPasswordInitial());

  Future<void> resetPassword({required String email}) async {
    emit(ForgotPasswordLoading());
    try {
      await _authRepository.resetPassword(email: email);
      emit(ForgotPasswordSuccess());
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      emit(ForgotPasswordFailure(message));
    }
  }
}