import 'dart:async';
import '../../domain/entities/dtc_code.dart';
import '../../domain/entities/sensor_reading.dart';
import '../../domain/repositories/obd_repository.dart';
import '../datasources/mock_obd_datasource.dart';

class MockObdRepositoryImpl implements ObdRepository {
  final MockObdDataSource dataSource;
  final _connectionStatusController = StreamController<bool>.broadcast();
  bool _isConnected = false;

  MockObdRepositoryImpl({required this.dataSource}) {
    _connectionStatusController.add(_isConnected);
  }

  @override
  Stream<bool> get connectionStatusStream => _connectionStatusController.stream;

  // ADDED THIS GETTER
  @override
  bool get isConnected => _isConnected;

  @override
  Future<void> connect() async {
    print('Connecting...');
    await Future.delayed(const Duration(seconds: 2));
    _isConnected = true;
    _connectionStatusController.add(_isConnected);
    print('Connected.');
  }

  @override
  Future<void> disconnect() async {
    print('Disconnecting...');
    await Future.delayed(const Duration(seconds: 1));
    _isConnected = false;
    _connectionStatusController.add(_isConnected);
    print('Disconnected.');
  }

  @override
  Future<List<DtcCode>> requestDtcCodes() async {
    if (!_isConnected) {
      throw Exception('Not connected to OBD device.');
    }
    return dataSource.fetchDtcCodes();
  }

  @override
  Stream<SensorReading> streamSensorData() {
    if (!_isConnected) {
      return const Stream.empty();
    }
    return dataSource.streamSensorData();
  }
}

