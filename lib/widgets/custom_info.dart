
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_SURFACE,
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 12.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.person,
            size: 45.sp,
            color: FB_TEXT,
          ),
          SizedBox(width: 10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16.sp,
                  color: FB_TEXT,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 12.sp,
                  color: FB_TEXT,
                ),
                CustomText(
                  text: description,
                  fontSize: 11.sp,
                  color: FB_TEXT,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          Icon(
            Icons.more_horiz,
            size: 22.sp,
            color: FB_DARK_PRIMARY,
          ),
        ],
      ),
    );
  }
}
