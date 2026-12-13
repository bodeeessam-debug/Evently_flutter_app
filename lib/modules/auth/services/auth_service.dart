import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static Future<User?> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user!.updateDisplayName(name);
      await credential.user!.sendEmailVerification();
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        throw 'The account already exists for that email.';
      }
      rethrow;
    } catch (e) {
      throw e.toString();
      print(e); // dead code
    }
  }

  static Future<User?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential' ||
          e.code == 'wrong-password' ||
          e.code == 'user-not-found') {
        throw 'Incorrect email or password.';
      } else {
        throw 'Login failed: ${e.code}';
      }
    }
  }

  static Future<void> resetPassword({required String email}) {
    return FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  static Future<UserCredential> signInWithGoogle() async {
    // Open Google Sign-In and wait for the user to choose an account.
    final googleAccount = await GoogleSignIn.instance.authenticate();//dh btft7 al sheet ely bt5tar mno al account

    // Get the ID token from the chosen Google account.
    // This token proves to Firebase which Google account signed in.
    final idToken = googleAccount.authentication.idToken;

    // If Google did not return a token, stop here.
    // The general catch block in AuthProvider handles this error.
    if (idToken == null) {
      throw "No Id token returned";
    }

    // Put the token inside a Google credential that Firebase Auth can use.
    final credential = GoogleAuthProvider.credential(idToken: idToken);

    // Firebase Auth checks the token and looks for the linked user.
    // If the user already exists, Firebase signs them in.
    // If this is their first sign-in, Firebase can create a user and sign them in.
    //
    // After a successful sign-in, the Future returns a UserCredential.
    // AuthProvider can get the signed-in user from result.user.
    return FirebaseAuth.instance.signInWithCredential(credential);
  }}
