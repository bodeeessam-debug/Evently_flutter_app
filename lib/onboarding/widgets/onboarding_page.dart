import 'package:evently_project/onboarding/model/onboarding_model.dart';
import 'package:evently_project/onboarding/widgets/dot_indicator/dot_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/onboarding_provider/onboarding_provider.dart';

class OnboardingPage extends StatelessWidget {
  OnboardingPage({super.key, required this.onboardingModel,required this.currentIndex});
  OnboardingModel onboardingModel;
  int currentIndex;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Column(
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
            children: List.generate(models.length, (index) {
              bool isSelected = currentIndex == index;

              return DotIndicator(isSelected: isSelected);
            }),
          ),
        ),
        SizedBox(height: 32.h),
        Text(onboardingModel.mainText, style: theme.textTheme.titleLarge),
        SizedBox(height: 8.h),
        Text(onboardingModel.secText, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
