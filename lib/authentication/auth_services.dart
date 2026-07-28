import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.standard();

  bool _isGoogleSigningIn = false;

  // =============================
  // RevenueCat User Binding
  // =============================
  Future<void> handleUserSignIn(String uniqueUserId) async {
    try {
      await Purchases.logIn(uniqueUserId);
      print("RevenueCat is now tracking ID: $uniqueUserId");
    } catch (e) {
      print("Failed to link RevenueCat: $e");
    }
  }

  // =============================
  // Email / Password Login
  // =============================
  Future<User?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user != null) {
        print("Login UID: ${user.uid}");
        await handleUserSignIn(user.uid);
      }

      return user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw Exception('No account found for this email.');
        case 'wrong-password':
          throw Exception('Incorrect password.');
        case 'invalid-email':
          throw Exception('Invalid email address.');
        default:
          throw Exception(e.message ?? 'Login failed.');
      }
    }
  }

  // =============================
  // Email / Password Sign Up
  // =============================
  Future<User?> signUp({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (password != confirmPassword) {
      throw Exception('Passwords do not match.');
    }

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user != null) {
        await user.updateDisplayName(username);
        await user.reload(); // Ensure the display name is updated
        print("Sign-up UID: ${user.uid}");
        await handleUserSignIn(user.uid);
      }

      return user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw Exception('Email is already registered.');
        case 'invalid-email':
          throw Exception('Invalid email address.');
        case 'weak-password':
          throw Exception('Password is too weak.');
        default:
          throw Exception(e.message ?? 'Signup failed.');
      }
    }
  }

  // =============================
  // Password Reset
  // =============================
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      print("Password reset email sent to $email");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception('No account found for this email.');
      }
      throw Exception(e.message ?? 'Password reset failed.');
    }
  }

  // =============================
  // Google Sign-In
  // =============================
  Future<User?> signInWithGoogle() async {
    if (_isGoogleSigningIn) return null;
    _isGoogleSigningIn = true;

    try {
      // Try silent sign-in first
      GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();
      googleUser ??= await _googleSignIn.signIn();

      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        print("Google Sign-In UID: ${user.uid}");
        await handleUserSignIn(user.uid);
      }

      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        throw Exception(
          'An account already exists with this email. Please login using your email/password.',
        );
      }
      throw Exception(e.message ?? 'Google sign-in failed.');
    } catch (e) {
      throw Exception('Google Sign-In failed: $e');
    } finally {
      _isGoogleSigningIn = false;
    }
  }

  // =============================
  // Logout
  // =============================
  Future<void> logout() async {
    await Purchases.logOut();
    await _auth.signOut();
    await _googleSignIn.signOut();
    print("User logged out successfully");
  }

  // =============================
  // Current User
  // =============================
  User? get currentUser => _auth.currentUser;
}