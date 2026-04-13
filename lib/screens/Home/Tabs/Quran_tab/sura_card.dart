import 'package:flutter/material.dart';
import '../../../../core/App_Color.dart';
import '../../../../core/Text_style.dart';
import '../../../../model/sura_model.dart';

class SuraCard extends StatelessWidget {
  final SuraModel sura;
  final Function(SuraModel) onSuraClick;

  const SuraCard({super.key, required this.sura, required this.onSuraClick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSuraClick(sura);
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/Islami Files/PNG Images/Vector.png',
                width: 50,
              ),
              Text(
                sura.suraNamber.toString(),
                style: TextStyles.smallLabel(textColor: AppColor.white),
              ),
            ],
          ),
          SizedBox(height: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.nameEN,
                  style: TextStyles.smallLabel(textColor: AppColor.white),
                ),
                Text(
                  sura.ayatNumber,
                  style: TextStyles.mediumBody(textColor: AppColor.white),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Text(
            sura.nameAR,
            style: TextStyles.smallLabel(textColor: AppColor.white),
          ),
        ],
      ),
    );
  }
}
