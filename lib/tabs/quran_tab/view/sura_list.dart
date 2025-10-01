import 'package:flutter/material.dart';
import 'package:islami/models/sura_models.dart';
import 'package:islami/tabs/quran_tab/sura_deatils.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:islami/common/app_conts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SuraListView extends StatelessWidget {
  const SuraListView({super.key, required this.searchText, required this.onNav});
  final String searchText;
  final void Function() onNav;

  @override
  Widget build(BuildContext context) {
    List<SuraModel> allSuras = SuraModel.getSurasList();
    List<SuraModel> suras = searchText.trim().isEmpty
        ? allSuras
        : allSuras.where((sura) {
            return sura.arName.contains(searchText) ||
                sura.enName.toLowerCase().contains(searchText.toLowerCase());
          }).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text(
            "Suras List",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteColor,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
        ),
        ListView.separated(
          itemCount: suras.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            SuraModel currentSura = suras[index];
            return ListTile(
              onTap: () {
                cashSuraToList(currentSura.index).then((value){
                  onNav();

                });
                Navigator.of(
                context,
              ).pushNamed(SuraDetails.routeName, arguments: currentSura);
              },
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.brightness_5,
                    size: 50,
                    color: AppColors.whiteColor,
                  ),
                  Text(
                    currentSura.index.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor,
                      fontFamily: AppConsts.fontFamily,
                    ),
                  ),
                ],
              ),

              title: Text(
                currentSura.enName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor,
                  fontFamily: AppConsts.fontFamily,
                ),
              ),
              subtitle: Text(
                "${currentSura.versesCount} Verses",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor,
                  fontFamily: AppConsts.fontFamily,
                ),
              ),
              trailing: Text(
                currentSura.arName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor,
                  fontFamily: AppConsts.fontFamily,
                ),
              ),
            );
          },

          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              endIndent: 65,
              indent: 65,
              color: AppColors.whiteColor,
            );
          },
        ),
      ],
    );
  }
  cashSuraToList(int index)async{
    SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> data = pref.getStringList(AppConsts.mostRecentKey) ?? [];
    Set<String> temp=data.toSet();
    data=temp.toList();
    data.remove(index.toString());
    data.add(index.toString());
    pref.setStringList(AppConsts.mostRecentKey, data);
  }
}
