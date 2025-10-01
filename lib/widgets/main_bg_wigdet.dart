import 'package:flutter/material.dart';

import '../common/app_conts.dart';
import '../theme/app_colors.dart';
import 'main_header.dart';

class MainBgWigdet extends StatelessWidget {
  final Widget? child;

  const MainBgWigdet({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.hadeethbg),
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