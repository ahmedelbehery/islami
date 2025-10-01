import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/tabs/quran_tab/view/most_recent.dart';
import 'package:islami/tabs/quran_tab/view/sura_list.dart';
import 'package:islami/tabs/quran_tab/widget/custom_textfield.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:islami/widgets/main_header.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      if (controller.text.length > 3) {
        setState(() {

        });
      }
    },);
  }
  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.quranTabbg),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.blackColor.withAlpha(180), AppColors.blackColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MainHeader(),
              CustomTextField(
                controller: controller,
                hintText: "Sura Name",
                prefixIcon: SvgPicture.asset(
                  AppConsts.quranIcon,
                  color: AppColors.goldColor,
                  width: 20,
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 20,
                    children: [
                      MostRecentView(),
                      SuraListView(searchText: controller.text,onNav: ()=>setState(() {

                      }),)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


}
