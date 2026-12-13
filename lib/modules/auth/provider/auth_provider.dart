import 'package:evently_project/core/service/toast_app.dart';
import 'package:evently_project/core/theme/app_colors.dart';
import 'package:evently_project/core/theme/app_theme.dart';
import 'package:evently_project/modules/auth/services/auth_service.dart';
import 'package:evently_project/modules/layout/screens/layout_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = await AuthService.createAccount(
        name: name,
        email: email,
        password: password,
      );
      ToastApp.show(context: context, title: 'Please check your email.');
    } catch (e) {
      ToastApp.show(
        context: context,
        title: e.toString(),
        type: ToastType.error,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = await AuthService.login(email: email, password: password);
      if (user!.emailVerified) {
        ToastApp.show(
          context: context,
          title: "Welcome back ${user.displayName}",
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return LayoutScreen();
            },
          ),
        );
      } else {
        ToastApp.show(context: context, title: 'Please check your email.');
      }
    } catch (e) {
      ToastApp.show(
        context: context,
        title: e.toString(),
        type: ToastType.error,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword({
    required String email,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();
    await AuthService.resetPassword(email: email);
    isLoading = false;
    notifyListeners();
    ToastApp.show(context: context, title: "Please, check your email");
  }

  Future<void> signInWithGoogle({required BuildContext context}) async {
    isLoading = true;
    notifyListeners();
    try {
      final credential = await AuthService.signInWithGoogle();
      if (credential.user != null) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => LayoutScreen()),
          );
        }
      }
    } on GoogleSignInException catch (error) {
      if (GoogleSignInExceptionCode.canceled == error.code) {
        return;
      }
      if (context.mounted) {
        ToastApp.show(
          context: context,
          title: 'Could not sign in with Google. Try again.',
        );
        return;
      }
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        ToastApp.show(
          context: context,
          title: e.message ?? "Could not sign in. Try again.",
        );
      }
    } catch (error) {
      if (context.mounted) {
        ToastApp.show(context: context, title: error.toString());
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
