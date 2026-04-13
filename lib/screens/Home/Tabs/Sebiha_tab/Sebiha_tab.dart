import 'package:flutter/material.dart';
import '../../../../core/App_Color.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  String zekr = "سبحان الله";

  void increaseCounter() {
    setState(() {
      counter++;
      if (counter == 33) {
        counter = 0;
        if (zekr == "سبحان الله") {
          zekr = "الحمد لله";
        } else if (zekr == "الحمد لله") {
          zekr = "الله أكبر";
        } else {
          zekr = "سبحان الله";
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("سبحة", style: TextStyle(color: AppColor.white)),
        backgroundColor: AppColor.black,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/Islami Files/PNG Images/close-up-islamic-new-year-with-quran-books.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: GestureDetector(
            onTap: increaseCounter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: 250,
                  height: 250,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      for (int i = 0; i < 33; i++)
                        Transform.rotate(
                          angle: (i * 360 / 33) * 3.14159 / 180,
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              width: 20,
                              height: 20,
                              margin: const EdgeInsets.only(top: 15),
                              decoration: const BoxDecoration(
                                color: Colors.amber,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black54,
                                    blurRadius: 4,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            zekr,
                            style: const TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "$counter",
                            style: const TextStyle(
                              fontSize: 30,
                              color: Colors.amber,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
