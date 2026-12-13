import 'package:evently_project/core/app_provider/app_provider.dart';
import 'package:evently_project/core/theme/app_colors.dart';
import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/start/widgets/selected_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:evently_project/onboarding/screens/onboarding_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    var localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/logo/eventlyLogo.png",
                  width: 142.w,
                  color: theme.primaryColor,
                ),
              ),
              SizedBox(height: 24.h),
              Center(
                child: Image.asset(
                  "assets/images/being-creative.png",
                  width: 343.w,
                  color: theme.primaryColorLight,
                ),
              ),
              SizedBox(height: 24.h),
              Text(localizations.startTitle, style: theme.textTheme.titleLarge),
              SizedBox(height: 8.h),
              Text(
                localizations.startDescription,
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.language,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      provider.changeLanguage("en");
                    },
                    child: SelectedWidget(
                      text: localizations.english,
                      isSelected: provider.langCode == "en",
                    ),
                  ),
                  SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      provider.changeLanguage("ar");
                    },
                    child: SelectedWidget(
                      text: localizations.arabic,
                      isSelected: provider.langCode == "ar",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.theme,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      provider.changeTheme(ThemeMode.light);
                    },
                    child: SelectedWidget(
                      icon: "assets/images/sun.png",
                      isSelected: provider.themeMode == ThemeMode.light,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  InkWell(
                    onTap: () {
                      provider.changeTheme(ThemeMode.dark);
                    },
                    child: SelectedWidget(
                      icon: "assets/images/moon.png",
                      isSelected: provider.themeMode == ThemeMode.dark,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) {
                    return OnboardingScreen();
                  },));
                },
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      localizations.startButton,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
