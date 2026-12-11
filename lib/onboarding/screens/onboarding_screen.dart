import 'package:evently_project/core/onboarding_provider/onboarding_provider.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:evently_project/onboarding/model/onboarding_model.dart';
import 'package:evently_project/onboarding/widgets/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      builder: (context, child) {
        final provider = Provider.of<OnboardingProvider>(context);
        Future<void> finishOnboarding() async {
          await provider.markOnboardingAsSeen();

          if (!context.mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => LoginScreen()),
          );
        }

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: provider.currentIndex > 0
                ? IconButton(
                    onPressed: provider.currentIndex == 0
                        ? null
                        : () {
                            provider.previousPage();
                          },

                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: theme.primaryColorLight,
                    ),
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(32, 32),
                      iconSize: 24,
                      backgroundColor: theme.primaryColorDark,
                      side: BorderSide(color: theme.dividerColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  )
                : null,
            title: Image.asset(
              'assets/logo/eventlyLogo.png',
              width: 142.w,
              height: 27.h,
            ),
            centerTitle: true,
            actions: [
              if (provider.currentIndex < provider.totalPages - 1)
                IconButton(
                  onPressed: finishOnboarding,
                  icon: Text(
                    'Skip',
                    style: theme.textTheme.titleLarge!.copyWith(
                      color: theme.primaryColorLight,
                      fontSize: 14.sp,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    fixedSize: const Size(62, 32),
                    iconSize: 24,
                    backgroundColor: theme.primaryColorDark,
                    side: BorderSide(color: theme.dividerColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: provider.pageController,
                      onPageChanged: provider.changeIndex,
                      itemCount: models.length,
                      itemBuilder: (context, index) {
                        return OnboardingPage(onboardingModel: models[index],currentIndex: provider.currentIndex,);
                      },
                    ),
                  ),
                  ElevatedButton(
                    onPressed: provider.currentIndex == provider.totalPages - 1
                        ? finishOnboarding
                        : () {
                            provider.nextPage();
                          },

                    child: Center(
                      child: Text(
                        provider.currentIndex == provider.totalPages - 1
                            ? 'Get started'
                            : 'Next',
                        style: theme.textTheme.titleLarge!.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
