import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/models/sura_models.dart';
import 'package:islami/tabs/quran_tab/widget/sura_dec.dart';
import 'package:islami/theme/app_colors.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName = "suraDetails";
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  String suraDetails = "";
  List<String> ayatList = [];
  @override
  Widget build(BuildContext context) {
    SuraModel suraModel =
        ModalRoute.of(context)!.settings.arguments as SuraModel;
    if (ayatList.isEmpty) {
      loadSura(suraModel.index);
    }
    return Scaffold(
      appBar: AppBar(title: Text(suraModel.enName)),
      body: Stack(
        alignment: Alignment.center,
        children: [
          SuraDecoration(),
          Column(
            children: [
              SizedBox(height: 16),
              Text(
                suraModel.arName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppConsts.fontFamily,
                  color: AppColors.goldColor,
                ),
              ),
              SizedBox(height: 42),
              Expanded(
                child: ayatList.isEmpty
                    ? CircularProgressIndicator()
                    : SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: RichText(
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.justify,
                          text: TextSpan(
                            children: [
                              for (int i = 0; i < ayatList.length; i++)
                                (TextSpan(text: "${ayatList[i]}(${i + 1})")),
                            ],
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: AppConsts.fontFamily,
                              color: AppColors.goldColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
              SizedBox(height: 120),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> loadSura(int index) async {
    String res = await rootBundle.loadString("assets/Suras/$index.txt");

    setState(() {
      ayatList = res.trim().split("\n");
    });
  }
}
