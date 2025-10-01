import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../models/sura_models.dart';

class MostRecentView extends StatefulWidget {
  const MostRecentView({super.key});

  @override
  State<MostRecentView> createState() => _MostRecentViewState();
}

class _MostRecentViewState extends State<MostRecentView> {
  List<SuraModel> mostRecent = [];
  @override
  void initState() {
    super.initState();
    loadMostRecent();
  }
  @override
  void didUpdateWidget(covariant MostRecentView oldWidget) {

    super.didUpdateWidget(oldWidget);
    loadMostRecent();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Text(
              "Most Recently",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.whiteColor,
                fontFamily: AppConsts.fontFamily,
              ),
            ),
          ),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mostRecent.length,
              itemBuilder: (context, index) {
                SuraModel sura = mostRecent[index];
                return SizedBox(
                  width: 290,
                  child: Card(
                    margin: EdgeInsets.only(left: index == 0 ? 20 : 10),
                    color: AppColors.goldColor,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 8.0,
                        bottom: 8,
                        right: 8,
                        left: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  sura.enName,
                                  style: TextStyle(
                                    fontFamily: AppConsts.fontFamily,
                                    fontSize: 24,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  sura.arName,
                                  style: TextStyle(
                                    fontFamily: AppConsts.fontFamily,
                                    fontSize: 24,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "${sura.versesCount} Verses",
                                  style: TextStyle(
                                    fontFamily: AppConsts.fontFamily,
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Image.asset(
                              AppConsts.suracard,
                              width: 150,
                              height: 135,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<List<SuraModel>> loadMostRecent() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> data = pref.getStringList(AppConsts.mostRecentKey) ?? [];

    List<SuraModel> suras = data
        .map((e) => SuraModel.getSurasList()[int.parse(e) - 1])
        .toList();
    setState(() {
      mostRecent = suras.reversed.toList();
    });

    return suras;
  }
}
