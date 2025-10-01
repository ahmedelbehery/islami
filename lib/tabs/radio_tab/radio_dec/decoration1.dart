import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:islami/widgets/main_header.dart';

class RadioBgWidget extends StatelessWidget {
  final Widget? child;

  const RadioBgWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.radiobk),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.blackColor.withAlpha(180),
              AppColors.blackColor
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              MainHeader(),
              if (child != null) Expanded(child: child!),
            ],
          ),
        ),
      ),
    );
  }
}