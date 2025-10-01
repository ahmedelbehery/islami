import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/common/design.dart';
import 'package:islami/tabs/hadeeth_tab/hadeeth_tab.dart';
import 'package:islami/tabs/quran_tab/quran_tab.dart';
import 'package:islami/tabs/radio_tab/radio_tab.dart';
import 'package:islami/tabs/sebha_tab/sebha_tab.dart';
import 'package:islami/tabs/time_tab/time_tab.dart';
import 'package:islami/theme/app_colors.dart';

class MainLayer extends StatefulWidget {
  static const String routeName="MainLayer";
  const MainLayer({super.key});

  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  int currentTab = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadeethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: tabs[currentTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTab,
        onTap: (value) {
          setState(() {
            currentTab = value;
          });
        },
        items: [
          customBottomNav(
            label: "Quran",
            iconPath: AppConsts.quranIcon,
            isSelected: currentTab == 0,
          ),
          customBottomNav(
            label: "Hadeeth",
            iconPath: AppConsts.hadeethIcon,
            isSelected: currentTab == 1,
          ),
          customBottomNav(
            label: "Sebha",
            iconPath: AppConsts.sebhaIcon,
            isSelected: currentTab == 2,
          ),
          customBottomNav(
            label: "Radio",
            iconPath: AppConsts.radioIcon,
            isSelected: currentTab == 3,
          ),
          customBottomNav(
            label: "Time",
            iconPath: AppConsts.timeIcon,
            isSelected: currentTab == 4,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem customBottomNav({
    required String label,
    required String iconPath,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: isSelected ? desgins.selectedItemDecoration : null,
        child: SvgPicture.asset(
          iconPath,
          width: isSelected ? 20 : 25,
          color: isSelected ? AppColors.whiteColor : null,
        ),
      ),
      label: label,
    );
  }
}
