import 'package:flutter/material.dart';
import '../../core/App_Color.dart';
import '../../model/sura_model.dart';
import 'Tabs/Quran_tab/Quran_tab.dart';
import 'Tabs/Radio_tab/Radio_tab.dart';
import 'Tabs/Sebiha_tab/Sebiha_tab.dart';
import 'Tabs/Time_tab/Time_tab.dart';
import 'Tabs/hadeth_tab/hadeth_tab.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  static const String routeName = "HomeScreen ";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    SuraModel.generateSuraList();
    super.initState();
  }

  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.black,
      body: tabs[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        backgroundColor: AppColor.gold,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedItemColor: AppColor.white,
        unselectedItemColor: AppColor.black,
        items: [
          BottomNavigationBarItem(
            icon: getBottomNavigationBarItem(
              selectedIndex == 0,
              'assets/Islami Files/PNG Images/ic_quran.png',
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: getBottomNavigationBarItem(
              selectedIndex == 1,
              'assets/Islami Files/PNG Images/ic_hadeth.png',
            ),
            label: 'Hadeth',
          ),
          BottomNavigationBarItem(
            icon: getBottomNavigationBarItem(
              selectedIndex == 2,
              'assets/Islami Files/PNG Images/ic_sebha.png',
            ),
            label: 'Sebiha',
          ),
          BottomNavigationBarItem(
            icon: getBottomNavigationBarItem(
              selectedIndex == 3,
              'assets/Islami Files/PNG Images/ic_radio.png',
            ),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            icon: getBottomNavigationBarItem(
              selectedIndex == 4,
              'assets/Islami Files/PNG Images/ic_time.png',
            ),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}

Widget getBottomNavigationBarItem(bool selected, String image) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: AppColor.black.withAlpha(selected ? 70 : 0),
      borderRadius: BorderRadius.circular(100),
    ),
    child: ImageIcon(AssetImage(image)),
  );
}
