import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:obd_flutter_app/features/auth/domain/entities/app_user.dart';
import 'package:obd_flutter_app/features/auth/domain/repositories/auth_repository.dart';

class FirebaseAuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final _userController = StreamController<AppUser?>.broadcast();

  FirebaseAuthRepositoryImpl({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance {
    _firebaseAuth.idTokenChanges().listen((firebaseUser) {
      if (firebaseUser != null) {
        _userController.add(AppUser(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          fullName: firebaseUser.displayName ?? '',
          isEmailVerified: firebaseUser.emailVerified,
        ));
      } else {
        _userController.add(null);
      }
    });
  }

  @override
  Stream<AppUser?> get user => _userController.stream;

  @override
  AppUser? get currentUser {
    final firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser == null) return null;
    return AppUser(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      fullName: firebaseUser.displayName ?? '',
      isEmailVerified: firebaseUser.emailVerified,
    );
  }

  // MODIFIED: The reloadUser method is now completely changed.
  @override
  Future<AppUser?> reloadUser() async {
    try {
      // 1. Reload data from Firebase server
      await _firebaseAuth.currentUser?.reload();

      // 2. Get the freshly reloaded user object
      final freshFirebaseUser = _firebaseAuth.currentUser;
      if (freshFirebaseUser == null) return null;

      // 3. Create a new AppUser from the fresh data and return it
      return AppUser(
        id: freshFirebaseUser.uid,
        email: freshFirebaseUser.email ?? '',
        fullName: freshFirebaseUser.displayName ?? '',
        isEmailVerified: freshFirebaseUser.emailVerified,
      );
    } catch (e) {
      print('Error reloading user: $e');
      return null; // Return null if there's an error
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      await _firebaseAuth.currentUser?.sendEmailVerification();
    } catch (e) {
      throw Exception('Failed to send verification email. Please try again.');
    }
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      await _firebaseAuth.currentUser?.reload();
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No account found for that email.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        case 'invalid-email':
          message = 'The email address is not valid.';
          break;
        case 'user-disabled':
          message = 'This user account has been disabled.';
          break;
        case 'invalid-credential':
          message = 'Incorrect email or password.';
          break;
        default:
          message = 'An unexpected error occurred. Please try again.';
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('Failed to sign in. Please check your connection.');
    }
  }

  @override
  Future<void> signUp(
      {required String email,
        required String password,
        required String fullName}) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);
      await userCredential.user?.updateDisplayName(fullName);
      await userCredential.user?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'weak-password':
          message = 'The password provided is too weak.';
          break;
        case 'email-already-in-use':
          message = 'An account already exists for that email.';
          break;
        case 'invalid-email':
          message = 'The email address is not valid.';
          break;
        default:
          message = 'An unexpected error occurred. Please try again.';
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('Failed to sign up. Please check your connection.');
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No account found for that email.';
          break;
        case 'invalid-email':
          message = 'The email address is not valid.';
          break;
        default:
          message = 'An unexpected error occurred. Please try again.';
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('Failed to send reset link. Please check your connection.');
    }
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}