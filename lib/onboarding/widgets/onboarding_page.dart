import 'package:evently_project/onboarding/model/onboarding_model.dart';
import 'package:evently_project/onboarding/widgets/dot_indicator/dot_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.onboardingModel,
    required this.currentIndex,
    required this.pageCount,
  });

  final OnboardingModel onboardingModel;
  final int currentIndex;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            onboardingModel.imagePath,
            color: theme.primaryColorLight,
            width: 343.w,
            height: 343.h,
          ),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(pageCount, (index) {
                return DotIndicator(isSelected: currentIndex == index);
              }),
            ),
          ),
          SizedBox(height: 32.h),
          Text(onboardingModel.mainText, style: theme.textTheme.titleLarge),
          SizedBox(height: 8.h),
          Text(onboardingModel.secText, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
