import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:obd_flutter_app/features/obd/domain/entities/sensor_reading.dart';
import 'package:obd_flutter_app/features/obd/domain/repositories/obd_repository.dart';
import 'package:obd_flutter_app/features/obd/domain/usecases/get_live_readings.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetLiveReadings getLiveReadings;
  final ObdRepository obdRepository;

  StreamSubscription<bool>? _connectionStatusSubscription;
  StreamSubscription<SensorReading>? _sensorSubscription;

  DashboardCubit({required this.getLiveReadings, required this.obdRepository})
      : super(DashboardInitial()) {
    _monitorConnectionStatus();
    if (obdRepository.isConnected) {
      _startStreaming();
    }
  }

  void _monitorConnectionStatus() {
    _connectionStatusSubscription =
        obdRepository.connectionStatusStream.listen((isConnected) {
          if (isConnected) {
            _startStreaming();
          } else {
            _stopStreaming();
          }
        });
  }

  void _startStreaming() {
    if (state is DashboardLoaded || _sensorSubscription != null) return;

    _sensorSubscription?.cancel();
    emit(DashboardLoading());
    try {
      _sensorSubscription = getLiveReadings().listen((reading) {
        emit(DashboardLoaded(reading: reading));
      }, onError: (error) {
        emit(DashboardError(message: "Failed to stream data: $error"));
      });
    } catch (e) {
      emit(DashboardError(message: "Error starting stream: $e"));
    }
  }

  void _stopStreaming() {
    _sensorSubscription?.cancel();
    _sensorSubscription = null;
    emit(DashboardInitial());
  }

  // A method to reset the cubit to its initial state.
  void reset() {
    _stopStreaming();
  }

  @override
  Future<void> close() {
    _connectionStatusSubscription?.cancel();
    _sensorSubscription?.cancel();
    return super.close();
  }
}