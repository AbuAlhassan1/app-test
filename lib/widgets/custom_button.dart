import 'package:flutter/cupertino.dart';
import '../config/constants.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.color,
    this.textColor,
    this.width,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    final buttonColor = color ?? AppColors.primary;
    final buttonTextColor = textColor ?? AppColors.surface;

    return SizedBox(
      width: width,
      height: height,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: isLoading ? null : onPressed,
        child: Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            color: isOutlined ? CupertinoColors.white : buttonColor,
            border: isOutlined ? Border.all(color: buttonColor, width: 2) : null,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          child: Center(
            child: isLoading
                ? CupertinoActivityIndicator(
                    color: isOutlined ? buttonColor : buttonTextColor,
                  )
                : Text(
                    text,
                    style: AppTextStyles.button.copyWith(
                      color: isOutlined ? buttonColor : buttonTextColor,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
