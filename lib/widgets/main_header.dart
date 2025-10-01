import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Image.asset(AppConsts.header, height: 150, width: 250),
    );
  }
}
