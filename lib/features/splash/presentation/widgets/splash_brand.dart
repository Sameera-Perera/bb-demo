import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../app/theme/app_theme.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text.rich(
            const TextSpan(
              children: [
                TextSpan(text: 'BudgetBro'),
                TextSpan(
                  text: '.',
                  style: TextStyle(color: AppTheme.accent),
                ),
              ],
            ),
            textAlign: TextAlign.center,
            style: textTheme.displayLarge?.copyWith(fontSize: 30.sp, letterSpacing: 1.5),
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          'Backpack. Budget. Bro',
          textAlign: TextAlign.center,
          style: textTheme.titleMedium?.copyWith(fontSize: 18.sp),
        ),
      ],
    );
  }
}
