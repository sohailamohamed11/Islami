import 'package:flutter/material.dart';
import 'package:islami_application/screens/Home/Home_Screen.dart';
import 'package:islami_application/screens/hadeth_screen/hadeth.dart';
import 'package:islami_application/screens/info_screen/info_screen.dart';
import 'package:islami_application/screens/splash_screen/splash_screen.dart';
import 'package:islami_application/screens/sura_details/sura_details.dart';

void main() {
  runApp(const islami());
}

class islami extends StatelessWidget {
  const islami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashScreen.routeName :(context)=> SplashScreen(),
        InfoScreen.routeName :(context)=> InfoScreen(),
        HomeScreen.routeName :(context)=> HomeScreen(),
        SuraDetailsScreen.routeName :(context)=> SuraDetailsScreen(),
        HadethDetailsScreen.routeName :(context)=> HadethDetailsScreen(),


      },

      initialRoute: SplashScreen.routeName,
    );
  }
}