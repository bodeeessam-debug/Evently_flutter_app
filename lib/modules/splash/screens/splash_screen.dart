import 'package:animate_do/animate_do.dart';
import 'package:evently_project/core/theme/app_colors.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:evently_project/modules/layout/screens/layout_screen.dart';
import 'package:evently_project/onboarding/screens/onboarding_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../start/screens/start_screen.dart';

import 'package:shared_preferences/shared_preferences.dart';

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
                duration: Duration(seconds: 3),
                child: Center(
                  child: Image.asset(
                    "assets/logo/eventlyLogo.png",
                    width: 309.w,
                  ),
                ),
              ),
            ),
            FadeInUp(
              delay: Duration(seconds: 2),
              onFinish: (direction) async {
                final SharedPreferences prefs =
                    await SharedPreferences.getInstance();


                if (!context.mounted) return;

                if (FirebaseAuth.instance.currentUser == null) {
                  var value = prefs.getBool('hasSeenOnboarding') ?? false;
                  if (value == true) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => StartScreen()),
                    );
                  }
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LayoutScreen();
                      },
                    ),
                  );
                }
              },
              child: Center(
                child: Image.asset("assets/logo/routeLogo.png", width: 214.w),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
