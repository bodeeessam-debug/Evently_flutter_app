import 'package:animate_do/animate_do.dart';
import 'package:evently_project/core/constant/app_keys.dart';
import 'package:evently_project/core/service/shared_preferences_service.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:evently_project/modules/layout/screens/layout_screen.dart';
import 'package:evently_project/modules/start/screens/start_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ZoomIn(
                duration: const Duration(seconds: 3),
                child: Center(
                  child: Image.asset('assets/logo/eventlyLogo.png', width: 309.w),
                ),
              ),
            ),
            FadeInUp(
              delay: const Duration(seconds: 2),
              onFinish: (_) {
                if (!context.mounted) return;

                final hasSeenOnboarding = SharedPreferencesService.instance
                    .get(AppKeys.hasSeenOnboarding) == true;

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) {
                      if (FirebaseAuth.instance.currentUser != null) {
                        return LayoutScreen();
                      }
                      return hasSeenOnboarding ? LoginScreen() : const StartScreen();
                    },
                  ),
                );
              },
              child: Center(
                child: Image.asset('assets/logo/routeLogo.png', width: 214.w),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
