import 'package:equatable/equatable.dart';

class SensorReading extends Equatable {
  final DateTime timestamp;
  final double speed;
  final int rpm;
  final double coolantTemp;
  final double fuelLevel;
  // ADDED: New fields for the new UI
  final double batteryVoltage;
  final double throttlePosition;

  const SensorReading({
    required this.timestamp,
    required this.speed,
    required this.rpm,
    required this.coolantTemp,
    required this.fuelLevel,
    // ADDED: New fields in constructor
    required this.batteryVoltage,
    required this.throttlePosition,
  });

  @override
  List<Object?> get props => [
    timestamp,
    speed,
    rpm,
    coolantTemp,
    fuelLevel,
    // ADDED: New fields in props
    batteryVoltage,
    throttlePosition,
  ];
}

