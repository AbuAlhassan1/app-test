import 'package:flutter/cupertino.dart';
import 'constants.dart';

class AppTheme {
  static CupertinoThemeData get lightTheme {
    return CupertinoThemeData(
      primaryColor: AppColors.primary,
      primaryContrastingColor: AppColors.surface,
      scaffoldBackgroundColor: AppColors.background,
      barBackgroundColor: AppColors.surface,
      textTheme: CupertinoTextThemeData(
        textStyle: AppTextStyles.body1.copyWith(fontFamily: 'Cairo'),
        actionTextStyle: AppTextStyles.body1.copyWith(
          color: AppColors.primary,
          fontFamily: 'Cairo',
        ),
        navTitleTextStyle: AppTextStyles.h3.copyWith(fontFamily: 'Cairo'),
        navLargeTitleTextStyle: AppTextStyles.h2.copyWith(fontFamily: 'Cairo'),
        tabLabelTextStyle: AppTextStyles.caption.copyWith(fontFamily: 'Cairo'),
      ),
    );
  }
}
