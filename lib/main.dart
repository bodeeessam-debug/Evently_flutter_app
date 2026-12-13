import 'package:evently_project/core/theme/app_theme.dart';
import 'package:evently_project/modules/splash/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'core/app_provider/app_provider.dart';
import 'core/service/shared_preferences_service.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  // Get Flutter ready so plugins like Firebase can talk to Android or iOS
  // before we open the app.
  WidgetsFlutterBinding.ensureInitialized();
  // Load saved settings before the app starts.
  await SharedPreferencesService.instance.init();

  // Start Firebase with the right settings for this device.
  // Wait until Firebase is ready before moving on.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Get Google Sign-In ready for when the user taps the Google button.
  await GoogleSignIn.instance.initialize();

  // Wait until the real screen size is available so ScreenUtil can
  // adjust sizes like .w, .h, and .sp for this screen.
  await ScreenUtil.ensureScreenSize();

  // Show the app after everything is ready.
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return ChangeNotifierProvider(
          create: (context) => AppProvider(),
          builder: (context, child) {
            var provider = Provider.of<AppProvider>(context);
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate, // Add this line
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: [
                //dh al lo8at ely al tatbee2 momkn y3rdha.
                Locale('en'), // English
                Locale('ar'), // Arabic
              ],
              locale: Locale(provider.langCode),
              themeMode: provider.themeMode,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              home: SplashScreen(),
            );
          },
        );
      },
    );
  }
}
