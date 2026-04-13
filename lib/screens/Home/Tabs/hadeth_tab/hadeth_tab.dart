import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/App_Color.dart';
import '../../../../model/hadeth_model.dart';
import '../../../hadeth_screen/hadeth.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadethModel> ahadeth = [];
  @override
  void initState() {
    _loadAhadeth();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/Islami Files/PNG Images/vertical-shot-hassan-ii-mosque-casablanca-morocco.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.black.withAlpha(70), AppColor.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              children: [
                Align(),
                SizedBox(height: 16),
                Expanded(
                  child: CarouselSlider(
                    items: ahadeth
                        .map(
                          (hadeth) => InkWell(
                            onTap: () {
                              Navigator.pushReplacementNamed(
                                context,
                                HadethDetailsScreen.routeName,
                                arguments: hadeth,
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColor.gold,
                                borderRadius: BorderRadius.circular(24),
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/Islami Files/PNG Images/welcome.png',
                                  ),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Row(
                                      children: [
                                        ImageIcon(
                                          AssetImage(
                                            "assets/Islami Files/PNG Images/img_right_corner.png",
                                          ),
                                          size: 64,
                                          color: AppColor.black,
                                        ),
                                        Expanded(
                                          child: Text(
                                            hadeth.title,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        ImageIcon(
                                          AssetImage(
                                            "assets/Islami Files/PNG Images/img_left_corner.png",
                                          ),
                                          size: 64,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(hadeth.content),
                                    ),
                                  ),
                                  Image.asset(
                                    'assets/Islami Files/PNG Images/Mosque-02.png',
                                    color: AppColor.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    options: CarouselOptions(
                      height: double.infinity,
                      viewportFraction: 0.75,
                      enableInfiniteScroll: true,
                      enlargeCenterPage: true,
                    ),
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _loadAhadeth() async {
    var content = await rootBundle.loadString(
      'assets/Islami Files/Hadeeth List.txt',
    );
    var ahadethString = content.trim().split("#");
    for (String hadethString in ahadethString) {
      var hadethLines = hadethString.trim().split("\n");
      String title = hadethLines[0];
      hadethLines = hadethLines.sublist(1);
      String contant = hadethLines.join(" ");
      ahadethString.add(HadethModel(title, content) as String);
    }
    setState(() {});
  }
}
