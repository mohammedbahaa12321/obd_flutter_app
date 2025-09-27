import 'package:equatable/equatable.dart';

class DtcCode extends Equatable {
  final String code;
  final String description;

  const DtcCode({required this.code, required this.description});

  @override
  List<Object?> get props => [code, description];
}
