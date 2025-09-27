import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  final String id;
  final String email;
  final String fullName;
  // ADDED: Property to track email verification status
  final bool isEmailVerified;

  const AppUser({
    required this.id,
    required this.email,
    required this.fullName,
    // ADDED: Initialize the new property
    this.isEmailVerified = false,
  });

  // An empty user which represents an unauthenticated user.
  static const empty = AppUser(id: '', email: '', fullName: '');

  @override
  List<Object?> get props => [id, email, fullName, isEmailVerified];
}

