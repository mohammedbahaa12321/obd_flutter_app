import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:obd_flutter_app/features/obd/domain/repositories/obd_repository.dart';

part 'connection_state.dart';

class ConnectionCubit extends Cubit<ConnectionState> {
  final ObdRepository obdRepository;
  ConnectionCubit({required this.obdRepository}) : super(ConnectionInitial());

  void connect(ConnectionType type) async {
    emit(ConnectionLoading());
    try {
      await obdRepository.connect();
      emit(ConnectionSuccess('Connected Successfully!', type));
    } catch (e) {
      emit(ConnectionFailure(e.toString()));
    }
  }

  void disconnect() async {
    await obdRepository.disconnect();
    emit(ConnectionInitial());
  }

  // A method to reset the cubit to its initial state.
  void reset() {
    emit(ConnectionInitial());
  }
}