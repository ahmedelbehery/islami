import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/tabs/sebha_tab/widget/decoration.dart';
import 'package:islami/theme/app_colors.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int currentIndex = 0;
  int phraseIndex = 0;

  final List<String> phrases = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  void _incrementCounter() {
    setState(() {
      currentIndex++;
      if (currentIndex > 30) {
        currentIndex = 0;
        phraseIndex = (phraseIndex + 1) % phrases.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SebhaBgWidget(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteColor,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: Center(
              child: GestureDetector(
                onTap: _incrementCounter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 100),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/images/sebha.png",
                          width: 380, height: 380),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            phrases[phraseIndex],
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "$currentIndex",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
