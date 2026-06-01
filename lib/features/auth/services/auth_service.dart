import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/register_form_model.dart';
import '../models/student_user_model.dart';

class AuthService {
  const AuthService();

  Future<StudentUserModel> registerStudent(RegisterFormModel form) async {
    UserCredential? credential;

    try {
      credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: form.email,
        password: form.password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthServiceException('Unable to create user account.');
      }

      await user.updateDisplayName(form.fullName);

      final student = StudentUserModel(
        uid: user.uid,
        fullName: form.fullName,
        email: form.email,
        role: 'student',
        status: 'active',
      );

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        ...student.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return student;
    } on FirebaseAuthException catch (error) {
      await _deleteCreatedUser(credential?.user);
      throw AuthServiceException(_authMessage(error));
    } on FirebaseException catch (error) {
      await _deleteCreatedUser(credential?.user);
      throw AuthServiceException(_firestoreMessage(error));
    } catch (_) {
      await _deleteCreatedUser(credential?.user);
      throw const AuthServiceException(
        'Something went wrong. Please try again.',
      );
    }
  }

  Future<User> loginStudent({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthServiceException('Unable to login.');
      }

      return user;
    } on FirebaseAuthException catch (error) {
      throw AuthServiceException(_authMessage(error));
    }
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  Future<void> _deleteCreatedUser(User? user) async {
    try {
      await user?.delete();
    } catch (_) {}
  }

  String _authMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Enter a valid email address.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'weak-password':
        return 'Please choose a stronger password.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      default:
        return error.message ?? 'Authentication failed.';
    }
  }

  String _firestoreMessage(FirebaseException error) {
    return error.message ?? 'Could not save student profile.';
  }
}

class AuthServiceException implements Exception {
  const AuthServiceException(this.message);

  final String message;
}