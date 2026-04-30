import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../widgets/splash_actions.dart';
import '../widgets/splash_brand.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Column(
            children: [
              const Spacer(flex: 6),
              const SplashBrand(),
              const Spacer(flex: 11),
              const SplashActions(),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}
