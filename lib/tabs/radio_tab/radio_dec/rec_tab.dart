import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';

class RecitersList {
  List<Widget> getRecitersCards() {
    return [
      reciterCard("Reciter Mishary Rashid", Icons.play_arrow),
      reciterCard("Reciter Abdul Basit", Icons.play_arrow),
      reciterCard("Reciter Maher Al-Muaiqly", Icons.play_arrow),
      reciterCard("Reciter Saad Al-Ghamdi", Icons.play_arrow),
    ];
  }

  Widget reciterCard(String title, IconData icon) {
    return Container(
      width: 390,
      height: 140,
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                "assets/images/mosq.png",
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                  fontFamily: AppConsts.fontFamily,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 40, color: AppColors.blackColor),
                  const SizedBox(width: 20),
                  Icon(Icons.volume_up, size: 28, color: AppColors.blackColor),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
