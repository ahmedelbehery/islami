import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/widgets/main_header.dart';

class TimeBgWidget extends StatelessWidget {
  final Widget? child;

  const TimeBgWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.timebk),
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