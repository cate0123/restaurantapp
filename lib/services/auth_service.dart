import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'cart_services.dart';
import 'notification_service.dart';

class AppUser {
  final String firstName;
  final String lastName;
  final String phone;
  final String email;

  const AppUser({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
  });
}

/// Firebase Authentication + Firestore profile (collection: users/{uid}).
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Email of the logged-in user, or null when nobody is logged in.
  String? get email => _auth.currentUser?.email;

  bool get isLoggedIn => _auth.currentUser != null;

  String _authMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'An account with this email already exists';
      case 'invalid-email':
        return 'Enter a valid email address';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later';
      case 'network-request-failed':
        return 'No internet connection. Please try again';
      case 'requires-recent-login':
        return 'Please log out and log in again, then retry';
      default:
        return 'Something went wrong (${e.code}). Please try again';
    }
  }

  /// Returns an error message, or null when the account was created.
  /// The new user is signed in automatically.
  Future<String?> signUp({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await _db.collection('users').doc(cred.user!.uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'phone': phone,
        'email': email.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });
      return null;
    } on FirebaseAuthException catch (e) {
      return _authMessage(e);
    } catch (e) {
      return 'Could not save your details. Please try again';
    }
  }

  /// Returns an error message, or null when login worked.
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _authMessage(e);
    } catch (e) {
      return 'Something went wrong. Please try again';
    }
  }

  Future<void> logout() async {
    // clear data that belongs to the previous user
    CartService.instance.clear();
    NotificationsService.instance.clear();
    await _auth.signOut();
  }

  /// Loads the saved profile from Firestore.
  Future<AppUser?> getProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final doc = await _db.collection('users').doc(user.uid).get();
      final data = doc.data();
      return AppUser(
        firstName: (data?['firstName'] ?? '') as String,
        lastName: (data?['lastName'] ?? '') as String,
        phone: (data?['phone'] ?? '') as String,
        email: user.email ?? '',
      );
    } catch (e) {
      return AppUser(
        firstName: '',
        lastName: '',
        phone: '',
        email: user.email ?? '',
      );
    }
  }

  /// Returns an error message, or null when saved.
  Future<String?> updateProfile({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return 'You are not logged in';
    try {
      await _db.collection('users').doc(user.uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'phone': phone,
        'email': user.email,
      }, SetOptions(merge: true));
      return null;
    } catch (e) {
      return 'Could not save your profile. Please try again';
    }
  }

  /// Returns an error message, or null when the password was changed.
  Future<String?> changePassword(String newPassword) async {
    final user = _auth.currentUser;
    if (user == null) return 'You are not logged in';
    try {
      await user.updatePassword(newPassword);
      return null;
    } on FirebaseAuthException catch (e) {
      return _authMessage(e);
    } catch (e) {
      return 'Could not change your password. Please try again';
    }
  }

  /// Sends a password reset email. Returns an error message, or null on success.
  Future<String?> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    } on FirebaseAuthException catch (e) {
      return _authMessage(e);
    } catch (e) {
      return 'Something went wrong. Please try again';
    }
  }
}