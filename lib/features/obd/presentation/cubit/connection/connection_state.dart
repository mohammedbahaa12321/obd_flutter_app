part of 'connection_cubit.dart';

// ADDED: Enum to define the connection type
enum ConnectionType { wifi, bluetooth }

abstract class ConnectionState extends Equatable {
  const ConnectionState();

  @override
  List<Object> get props => [];
}

class ConnectionInitial extends ConnectionState {}

class ConnectionLoading extends ConnectionState {}

class ConnectionSuccess extends ConnectionState {
  final String message;
  // ADDED: Property to hold the connection type
  final ConnectionType type;

  const ConnectionSuccess(this.message, this.type);

  @override
  // MODIFIED: Added type to props for Equatable
  List<Object> get props => [message, type];
}

class ConnectionFailure extends ConnectionState {
  final String error;

  const ConnectionFailure(this.error);

  @override
  List<Object> get props => [error];
}

