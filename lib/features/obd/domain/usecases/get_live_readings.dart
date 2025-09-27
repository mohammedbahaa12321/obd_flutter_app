import '../entities/sensor_reading.dart';
import '../repositories/obd_repository.dart';

class GetLiveReadings {
  final ObdRepository repository;

  GetLiveReadings(this.repository);

  // The call method makes the class callable like a function.
  Stream<SensorReading> call() {
    return repository.streamSensorData();
  }
}
