import '../entities/dtc_code.dart';
import '../entities/sensor_reading.dart';

abstract class ObdRepository {
  /// Stream that emits the current connection status (true for connected, false for disconnected).
  Stream<bool> get connectionStatusStream;

  /// Getter to check the current connection state synchronously.
  bool get isConnected; // ADDED THIS LINE

  /// Initiates a connection to the OBD device.
  Future<void> connect();

  /// Terminates the connection to the OBD device.
  Future<void> disconnect();

  /// Streams live sensor data from the device.
  Stream<SensorReading> streamSensorData();

  /// Requests Diagnostic Trouble Codes (DTCs) from the device.
  Future<List<DtcCode>> requestDtcCodes();
}

