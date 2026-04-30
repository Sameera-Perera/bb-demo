import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../../../app/theme/app_theme.dart';

class SplashActions extends StatelessWidget {
  const SplashActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 88.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _AuthButton(
              onPressed: () {},
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.mutedText,
              borderColor: AppTheme.border,
              icon: SvgPicture.asset(
                'assets/google-icon-logo.svg',
                width: 6.w,
                height: 6.w,
              ),
              label: 'Sign in with Google',
            ),
            SizedBox(height: 1.4.h),
            _AuthButton(
              onPressed: () {},
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              icon: SvgPicture.asset(
                'assets/apple-black-logo.svg',
                width: 6.w,
                height: 6.w,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              label: 'Sign in with Apple',
            ),
            SizedBox(height: 1.h),
            Center(
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.mutedText,
                ),
                child: const _EmailSignUpLabel(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmailSignUpLabel extends StatelessWidget {
  const _EmailSignUpLabel();

  @override
  Widget build(BuildContext context) {
    final baseStyle = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(color: AppTheme.mutedText, fontSize: 16.sp);
    final underlineStyle = baseStyle?.copyWith(
      decoration: TextDecoration.underline,
      decorationColor: AppTheme.mutedText,
      decorationThickness: 1.5,
    );
    final plainStyle = baseStyle?.copyWith(decoration: TextDecoration.none);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: 'or Si', style: underlineStyle),
          TextSpan(text: 'g', style: plainStyle),
          TextSpan(text: 'n u', style: underlineStyle),
          TextSpan(text: 'p', style: plainStyle),
          TextSpan(text: ' with email', style: underlineStyle),
        ],
      ),
      semanticsLabel: 'or Sign up with email',
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _AuthButton extends StatelessWidget {
  const _AuthButton({
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    required this.label,
    this.borderColor,
  });

  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final Widget icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 10),
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        side: BorderSide(color: borderColor ?? backgroundColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(3.w),
        ),
        textStyle: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(fontSize: 16.sp),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 8.w,
            child: Center(child: icon),
          ),
          SizedBox(width: 3.w),
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}
