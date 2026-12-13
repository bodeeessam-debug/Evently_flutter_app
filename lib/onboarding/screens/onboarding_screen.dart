import 'package:evently_project/core/onboarding_provider/onboarding_provider.dart';
import 'package:evently_project/core/service/toast_app.dart';
import 'package:evently_project/l10n/app_localizations.dart';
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
    final localizations = AppLocalizations.of(context)!;
    final models = buildOnboardingModels(localizations);

    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      builder: (context, child) {
        final provider = Provider.of<OnboardingProvider>(context);
        final isLastPage = provider.currentIndex == models.length - 1;

        Future<void> finishOnboarding() async {
          try {
            await provider.finishOnboarding(context);
          } catch (_) {
            if (!context.mounted) return;
            ToastApp.show(
              context: context,
              title: AppLocalizations.of(context)!.onboardingSaveFailed,
            );
          }
        }

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: provider.currentIndex > 0
                ? IconButton(
              onPressed: provider.previousPage,
              icon: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_forward_ios_rounded
                    : Icons.arrow_back_ios_new_rounded,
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
              if (!isLastPage)
                IconButton(
                  onPressed: finishOnboarding,
                  icon: Text(
                    localizations.onboardingSkipButton,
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
                        return OnboardingPage(
                          onboardingModel: models[index],
                          currentIndex: provider.currentIndex,
                          pageCount: models.length,
                        );
                      },
                    ),
                  ),
                  ElevatedButton(
                    onPressed: isLastPage ? finishOnboarding : provider.nextPage,
                    child: Center(
                      child: Text(
                        isLastPage
                            ? localizations.onboardingGetStartedButton
                            : localizations.onboardingNextButton,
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
