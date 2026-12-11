import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
 
enum CustomButtonType {
  elevated,
  outlined,
  text,
}
 
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = CustomButtonType.elevated,
    this.fontColor = FB_TEXT,
    this.buttonColor = FB_PRIMARY,
    this.outlineColor = FB_DARK_PRIMARY,
  });
 
  final String buttonName;
  final VoidCallback onPressed;
  final CustomButtonType buttonType;
  final Color fontColor;
  final Color buttonColor;
  final Color outlineColor;
 
  @override
  Widget build(BuildContext context) {
    final child = Text(
      buttonName,
      style: TextStyle(
        fontSize: 12.sp,
        color: fontColor,
        fontWeight: FontWeight.w600,
      ),
    );
 
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
 
    switch (buttonType) {
      case CustomButtonType.outlined:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: fontColor,
            side: BorderSide(color: outlineColor),
            shape: shape,
            padding: EdgeInsets.symmetric(
              horizontal: 25.w,
              vertical: 10.h,
            ),
          ),
          child: child,
        );
 
      case CustomButtonType.text:
        return TextButton(
          onPressed: onPressed,
          child: child,
        );
 
      case CustomButtonType.elevated:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: fontColor,
            shape: shape,
            padding: EdgeInsets.symmetric(
              horizontal: 25.w,
              vertical: 10.h,
            ),
          ),
          child: child,
        );
    }
  }
}