import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/tabs/time_tab/widget_dec/azkar_card.dart';
import 'package:islami/tabs/time_tab/widget_dec/prayer_card.dart';
import 'package:islami/tabs/time_tab/widget_dec/widget_dec.dart';
import 'package:islami/theme/app_colors.dart';


class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return TimeBgWidget(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
             PrayerTimeCard(),
             SizedBox(height: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                  "Azkar",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor
                  ),
                ),
                 SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AzkarCard(
                        title: "Evening Azkar",
                        image: AppConsts.evenazkar,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: AzkarCard(
                        title: "Morning Azkar",
                        image: AppConsts.morazkar,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
