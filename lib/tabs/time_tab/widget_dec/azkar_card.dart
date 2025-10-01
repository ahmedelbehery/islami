import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';

class AzkarCard extends StatelessWidget {
  final String title;
  final String image;

  const AzkarCard({super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.goldColor, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 185, fit: BoxFit.contain),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w600,
              fontSize: 20,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
