import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../features/splash/presentation/pages/splash_page.dart';
import 'theme/app_theme.dart';

class BudgetBroApp extends StatelessWidget {
  const BudgetBroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          title: 'BudgetBro',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: const SplashPage(),
        );
      },
    );
  }
}
