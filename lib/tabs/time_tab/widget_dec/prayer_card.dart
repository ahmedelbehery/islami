import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';

class PrayerTimeCard extends StatelessWidget {
  const PrayerTimeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.brownColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "16 Jul, 2024",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                    fontFamily: AppConsts.fontFamily,
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    "Pray Time",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppColors.blackColor,
                      fontFamily: AppConsts.fontFamily,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Tuesday",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      fontFamily: AppConsts.fontFamily,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.brownColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "09 Muh, 1446",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                    fontFamily: AppConsts.fontFamily,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                PrayerTimeItem(title: "Fajr", time: "03:45", period: "AM"),
                PrayerTimeItem(title: "Sunrise", time: "05:18", period: "AM"),
                PrayerTimeItem(title: "Dhuhr", time: "01:01", period: "PM"),
                PrayerTimeItem(
                    title: "Asr", time: "04:38", period: "PM", isActive: true),
                PrayerTimeItem(title: "Maghrib", time: "07:57", period: "PM"),
                PrayerTimeItem(title: "Isha", time: "09:14", period: "PM"),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Next Pray - 02:32",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: AppConsts.fontFamily,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.volume_off, color: AppColors.blackColor),
            ],
          ),
        ],
      ),
    );
  }
}

class PrayerTimeItem extends StatelessWidget {
  final String title;
  final String time;
  final String period;
  final bool isActive;

  const PrayerTimeItem({
    super.key,
    required this.title,
    required this.time,
    required this.period,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.blackColor
            : AppColors.blackColor.withOpacity(0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.whiteColor,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.whiteColor,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
          Text(
            period,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.whiteColor,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
