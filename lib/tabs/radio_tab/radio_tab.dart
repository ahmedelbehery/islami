import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/tabs/radio_tab/radio_dec/decoration1.dart';
import 'package:islami/tabs/radio_tab/radio_dec/rec_tab.dart';
import 'package:islami/theme/app_colors.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool isRadioSelected = true;

  @override
  Widget build(BuildContext context) {
    return RadioBgWidget(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isRadioSelected = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isRadioSelected
                            ? AppColors.goldColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        "Radio",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppConsts.fontFamily,
                          color: isRadioSelected
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isRadioSelected = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: !isRadioSelected
                            ? AppColors.goldColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        "Reciters",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppConsts.fontFamily,
                          color: !isRadioSelected
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: isRadioSelected
                  ? [
                radioCard("Radio Ibrahim Al-Akdar", Icons.play_arrow, true),
                radioCard("Radio Al-Qaria Yassen", Icons.pause, false,
                    isActive: true),
                radioCard("Radio Ahmed Al-trabulsi", Icons.play_arrow, true),
                radioCard("Radio Addokali Mohammad Alalim",
                    Icons.play_arrow, true),
              ]
                  : RecitersList().getRecitersCards(),
            ),
          ),
        ],
      ),
    );
  }

  Widget radioCard(
      String title,
      IconData icon,
      bool volumeOn, {
        bool isActive = false,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                "assets/images/mosq.png",
                fit: BoxFit.fitWidth,
                width: double.infinity,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 40, color: AppColors.blackColor),
                  const SizedBox(width: 20),
                  Icon(
                    volumeOn ? Icons.volume_up : Icons.volume_off,
                    size: 28,
                    color: AppColors.blackColor,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
