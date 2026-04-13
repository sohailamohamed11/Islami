import 'package:flutter/material.dart';
import '../../core/App_Color.dart';
import '../../core/Text_style.dart';

class ContantDetailsWidget extends StatelessWidget {
  const ContantDetailsWidget({
    super.key,
    required this.title,
    required this.content,
  });
  final String title;
  final String content;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Image.asset(
                  "assets/Islami Files/PNG Images/img_right_corner.png",
                ),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyles.mediumLabel(textColor: AppColor.gold),
                    textAlign: TextAlign.center,
                  ),
                ),
                Image.asset(
                  "assets/Islami Files/PNG Images/img_left_corner.png",
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Text(
                content,
                style: TextStyles.largeBody(textColor: AppColor.gold),
              ),
            ),
          ),
          Image.asset("assets/Islami Files/PNG Images/Mosque-02.png"),
        ],
      ),
    );
  }
}
