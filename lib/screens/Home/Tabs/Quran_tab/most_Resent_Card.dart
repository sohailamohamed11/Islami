import 'package:flutter/material.dart';
import '../../../../core/App_Color.dart';
import '../../../../core/Text_style.dart';
import '../../../../model/sura_model.dart';

class MostRecentCard extends StatelessWidget {
  const MostRecentCard({
    super.key,
    required this.sura,
    required this.onSuraClick,
  });
  final SuraModel sura;
  final Function(SuraModel) onSuraClick;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSuraClick(sura);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.gold,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.nameEN,
                  style: TextStyles.mediumLabel(textColor: AppColor.black),
                ),
                Text(
                  sura.nameAR,
                  style: TextStyles.mediumLabel(textColor: AppColor.black),
                ),
                Text(
                  sura.ayatNumber,
                  style: TextStyles.mediumLabel(textColor: AppColor.black),
                ),
              ],
            ),
            Image.asset('assets/Islami Files/PNG Images/reading.png'),
          ],
        ),
      ),
    );
  }
}
