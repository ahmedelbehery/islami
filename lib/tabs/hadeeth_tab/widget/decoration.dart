import 'package:flutter/material.dart';

import '../../../common/app_conts.dart';

class HadeethDecoration extends StatelessWidget {
  const HadeethDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: Opacity(
              opacity: 0.35,
              child: Image.asset(
                AppConsts.hadeethcenter,
                width: 260,
                height: 360,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                AppConsts.hadeethconer2,
                width: 80,
                height: 80,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(3.14159),
                child: Image.asset(
                  AppConsts.hadeethconer1,
                  width: 80,
                  height: 80,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              AppConsts.hadeethmosq,

              fit: BoxFit.cover,
              height: 100,
            ),
          ),
        ],
      ),
    );
  }
}
