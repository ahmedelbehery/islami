import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/hadeeth_model.dart';
import 'package:islami/tabs/hadeeth_tab/widget/decoration.dart';
import 'package:islami/widgets/main_bg_wigdet.dart';

import '../../common/app_conts.dart';
import '../../theme/app_colors.dart';

class HadeethTab extends StatefulWidget {
  const HadeethTab({super.key});

  @override
  State<HadeethTab> createState() => _HadeethTabState();
}

class _HadeethTabState extends State<HadeethTab> {
  PageController controller = PageController(
    viewportFraction: 0.8,
    initialPage: 0,
  );
  int currentPage = 0;
  List<HadeethModel> dataList = [];

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      controller.page;
      if ((controller.page ?? 0).toInt() != currentPage) {
        setState(() {
          currentPage = (controller.page ?? 0).toInt();
        });
      }
    });
    loadHadeeth();
  }
  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MainBgWigdet(
      child: dataList.isEmpty
          ? Center(child: CircularProgressIndicator())
          : PageView.builder(
              controller: controller,
              itemCount: dataList.length,
              itemBuilder: (context, index) {
                HadeethModel hadeeth = dataList[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: index != currentPage ? 20.0 : 0,
                  ),
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                    padding: EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      color: AppColors.goldColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        HadeethDecoration(),
                        Column(
                          children: [
                            SizedBox(height: 42),
                            Text(
                              hadeeth.title,
                              style: TextStyle(
                                fontSize: 24,
                                fontFamily: AppConsts.fontFamily,
                                fontWeight: FontWeight.bold,
                                color: AppColors.blackColor,
                              ),
                            ),
                            SizedBox(height: 10),
                            Expanded(
                              child: SingleChildScrollView(
                                child: Text(
                                  hadeeth.content,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: AppConsts.fontFamily,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blackColor,
                                  ),
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.justify,
                                ),
                              ),
                            ),
                            SizedBox(height: 100),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  loadHadeeth() async {
    List<HadeethModel> ahadethList = [];
    String res = await rootBundle.loadString("assets/Hadeeth/hadeeths.txt");
    List<String> ahadeeth = res.split("#");
    for (var i = 0; i < ahadeeth.length; i++) {
      String hadeeth = ahadeeth[i].trim();
      String title = hadeeth.split("\n").first;
      hadeeth.split("\n");
      String content = hadeeth.substring(title.length).trim();
      HadeethModel hadeethModel = HadeethModel(
        title: title,
        content: content,
        index: i,
      );
      ahadethList.add(hadeethModel);
    }
    setState(() {
      dataList = ahadethList;
    });
  }
}
