import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  FirebaseAuth? get _auth {
    try {
      return FirebaseAuth.instance;
    } catch (e) {
      debugPrint('FirebaseAuth instance error: $e');
      return null;
    }
  }

  // Stream of Auth State Changes
  Stream<User?> get authStateChanges {
    final auth = _auth;
    if (auth == null) {
      return Stream.value(null);
    }
    return auth.authStateChanges();
  }

  // Get Current User
  User? get currentUser {
    try {
      return _auth?.currentUser;
    } catch (_) {
      return null;
    }
  }

  // Sign Up with Email & Password
  Future<String?> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    final auth = _auth;
    if (auth == null) {
      return 'Firebase is not initialized. Please check your Firebase configuration.';
    }
    try {
      UserCredential credential = await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Update Display Name if provided
      if (fullName != null && fullName.isNotEmpty) {
        await credential.user?.updateDisplayName(fullName.trim());
      }
      return null; // Success (no error)
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    } catch (e) {
      return 'An unexpected error occurred: ${e.toString()}';
    }
  }

  // Sign In with Email & Password
  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final auth = _auth;
    if (auth == null) {
      return 'Firebase is not initialized. Please check your Firebase configuration.';
    }
    try {
      await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null; // Success (no error)
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    } catch (e) {
      return 'An unexpected error occurred: ${e.toString()}';
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await _auth?.signOut();
    } catch (e) {
      debugPrint('Error signing out: $e');
    }
  }

  // Friendly Error Handling
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'invalid-email':
        return 'The email address is invalid.';
      case 'weak-password':
        return 'The password is too weak. Choose a stronger password.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      default:
        return e.message ?? 'Authentication failed. Code: ${e.code}';
    }
  }
}

