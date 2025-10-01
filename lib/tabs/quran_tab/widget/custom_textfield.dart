import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';

import 'package:islami/theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.padding,
    required this.controller,
  });
  final String? hintText;
  final Widget? prefixIcon;
  final EdgeInsetsGeometry? padding;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20.0),
      child: TextField(
        controller: controller,
        cursorColor: AppColors.goldColor,
        style: TextStyle(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.normal,
          fontSize: 16,
          fontFamily: AppConsts.fontFamily,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.blackColor.withValues(alpha: 0.7),
          border: _getBorder(),
          enabledBorder: _getBorder(),
          focusedBorder: _getBorder().copyWith(
            borderSide: BorderSide(color: AppColors.goldColor, width: 2),
          ),
          hintText: hintText,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: prefixIcon,
          ),
          hintStyle: TextStyle(
            color: AppColors.whiteColor.withValues(alpha: 0.5),
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }

  OutlineInputBorder _getBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.grayColor),
    );
  }
}
