import 'package:flutter/material.dart';
import 'package:islami_application/screens/Home/Tabs/Quran_tab/sura_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/App_Color.dart';
import '../../../../core/Text_style.dart';
import '../../../../model/sura_model.dart';
import '../../../sura_details/sura_details.dart';
import 'most_Resent_Card.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> searchList = [];
  List<SuraModel> mostRecent = [];

  @override
  void initState() {
    _loadMostRecent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/Islami Files/PNG Images/taj-mahal-agra-india.jpg',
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/Islami Files/PNG Images/img_header.png",
                    width: MediaQuery.of(context).size.width * 0.6,
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    onChanged: (input) {
                      _searchInSuraList(input);
                    },
                    decoration: InputDecoration(
                      hintText: 'search',
                      hintStyle: TextStyle(color: AppColor.white),
                      filled: true,
                      fillColor: AppColor.black.withAlpha(70),
                      prefix: ImageIcon(
                        AssetImage(
                          'assets/Islami Files/PNG Images/ic_quran.png',
                        ),
                        color: AppColor.gold,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 2, color: AppColor.gold),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 2, color: AppColor.gold),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      if (searchList.isEmpty) {
                        return CustomScrollView(
                          slivers: [
                            SliverToBoxAdapter(child: SizedBox(height: 16)),
                            if (mostRecent.isNotEmpty)
                              SliverToBoxAdapter(
                                child: SizedBox(
                                  height: 180,
                                  child: ListView.separated(
                                    padding: EdgeInsets.all(16),
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) =>
                                        MostRecentCard(
                                          sura: mostRecent[index],
                                          onSuraClick: onSuraClick,
                                        ),
                                    separatorBuilder: (context, index) =>
                                        SizedBox(width: 8.0),
                                    itemCount: mostRecent.length,
                                  ),
                                ),
                              ),

                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: SizedBox(height: 16),
                              ),
                            ),

                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Text(
                                  'Most Recent ',
                                  style: TextStyles.smallLabel(
                                    textColor: AppColor.white,
                                  ),
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(child: SizedBox(height: 16)),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Text(
                                  'sura List ',
                                  style: TextStyles.smallLabel(
                                    textColor: AppColor.white,
                                  ),
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(child: SizedBox(height: 16)),
                            SliverList.separated(
                              itemBuilder: (context, index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: SuraCard(
                                  sura: SuraModel.suraList[index],
                                  onSuraClick: onSuraClick,
                                ),
                              ),
                              separatorBuilder: (_, _) => Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Divider(indent: 40, endIndent: 40),
                              ),
                              itemCount: SuraModel.suraList.length,
                            ),
                          ],
                        );
                      } else {
                        return ListView.separated(
                          padding: EdgeInsets.all(16),
                          itemBuilder: (context, index) => SuraCard(
                            sura: searchList[index],
                            onSuraClick: onSuraClick,
                          ),
                          separatorBuilder: (_, _) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Divider(indent: 40, endIndent: 40),
                          ),
                          itemCount: searchList.length,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _searchInSuraList(String input) {
    if (input.isEmpty) {
      searchList = [];
    } else {
      searchList = SuraModel.suraList
          .where((e) => e.nameAR.contains(input))
          .toList();
      if (input.isEmpty) {
        searchList = SuraModel.suraList
            .where((e) => e.nameEN.contains(input))
            .toList();
      }
    }
    setState(() {});
  }

  Future<void> _loadMostRecent() async {
    mostRecent = [];
    SharedPreferences preferences = await SharedPreferences.getInstance();
    var mostRecentList = preferences.getStringList('mostRecent') ?? [];
    for (String suraNumber in mostRecentList) {
      var number = int.parse(suraNumber);
      mostRecent.add(SuraModel.suraList[(number - 1)]);
    }
    setState(() {});
    Future<void> storeSuraId(int suraNamber) async {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      var mostRecent = sharedPreferences.getStringList("mostRecent") ?? [];
      if (mostRecent!.contains(suraNamber.toString())) {
        mostRecent.removeWhere((e) => e == suraNamber.toString());
      }
      mostRecent = [suraNamber.toString(), ...mostRecent];
      await sharedPreferences.setStringList('mostRecent', mostRecent);
    }
  }

  onSuraClick(SuraModel sura) {
    storeSuraId(sura.suraNamber);
    Navigator.pushReplacementNamed(
      context,
      SuraDetailsScreen.routeName,
      arguments: sura,
    );
  }
}

void storeSuraId(int suraNamber) {}
