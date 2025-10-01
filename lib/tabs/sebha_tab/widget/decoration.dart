import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:islami/widgets/main_header.dart';

class SebhaBgWidget extends StatelessWidget {
  final Widget? child;

  const SebhaBgWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.sebhabk),
          fit: BoxFit.cover,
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
    );
  }
}