import 'dart:async';
import 'dart:math';
import '../../domain/entities/dtc_code.dart';
import '../../domain/entities/sensor_reading.dart';

abstract class MockObdDataSource {
  Stream<SensorReading> streamSensorData();
  // ADDED: The missing method declaration.
  Future<List<DtcCode>> fetchDtcCodes();
}

class MockObdDataSourceImpl implements MockObdDataSource {
  final Random _random = Random();

  @override
  Stream<SensorReading> streamSensorData() {
    return Stream.periodic(const Duration(seconds: 1), (_) {
      return _generateReading();
    });
  }

  // ADDED: Implementation for the missing method.
  @override
  Future<List<DtcCode>> fetchDtcCodes() async {
    // Simulate a delay for fetching codes
    await Future.delayed(const Duration(milliseconds: 750));
    // Return a predefined list of mock DTC codes
    return [
      const DtcCode(code: 'P0171', description: 'System Too Lean (Bank 1)'),
      const DtcCode(
          code: 'P0420',
          description: 'Catalyst System Efficiency Below Threshold'),
    ];
  }

  SensorReading _generateReading() {
    return SensorReading(
      timestamp: DateTime.now(),
      speed: _random.nextInt(180).toDouble(),
      rpm: 800 + _random.nextInt(7200),
      coolantTemp: 60 + _random.nextDouble() * 60,
      fuelLevel: _random.nextDouble() * 100,
      batteryVoltage: 13.5 + _random.nextDouble() * 0.7,
      throttlePosition: _random.nextDouble() * 100,
    );
  }
}

