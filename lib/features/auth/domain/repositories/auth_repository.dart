import 'dart:async';
import '../entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> get user;
  AppUser? get currentUser;

  Future<void> signIn({required String email, required String password});
  Future<void> signUp(
      {required String email,
        required String password,
        required String fullName});
  Future<void> resetPassword({required String email});
  Future<void> signOut();
  Future<void> sendEmailVerification();

  // MODIFIED: This method will now return the updated user.
  Future<AppUser?> reloadUser();
}