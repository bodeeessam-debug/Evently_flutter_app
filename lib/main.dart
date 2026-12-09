import 'package:evently_project/core/theme/app_theme.dart';
import 'package:evently_project/modules/splash/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'core/app_provider/app_provider.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  //Prepare flutter's messaging channels before calling the firebase plugin.
  WidgetsFlutterBinding.ensureInitialized();
  //Wait for the firebase to finish initializing before starting the UI.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await ScreenUtil.ensureScreenSize();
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
