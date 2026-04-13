import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/App_Color.dart';
import '../../core/Text_style.dart';
import '../../model/sura_model.dart';
import '../widgets/contant_Details_widgets.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});
  static const String routeName = ' Sura Details Screen';

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late SuraModel sura;

  String? content;

  @override
  Widget build(BuildContext context) {
    sura = ModalRoute.of(context)?.settings.arguments as SuraModel;
    if (content == null) {
      readSuraDetails(sura.suraNamber);
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColor.gold,
        title: Text(
          sura.nameEN,

          style: TextStyles.mediumLabel(textColor: AppColor.black),
        ),
      ),
      body: content == null
          ? Center(child: CircularProgressIndicator())
          : Directionality(
              textDirection: TextDirection.rtl,
              child: ContantDetailsWidget(
                title: sura.nameAR,
                content: content ?? "",
              ),
            ),
    );
  }

  Future<void> readSuraDetails(int suraNamber) async {
    String suraContent = await rootBundle.loadString(
      'assets/Islami Files/Suras/$suraNamber.txt',
    );
    List<String> suraAyas = suraContent.trim().split('\n');
    suraContent = '';
    for (int i = 0; i < suraAyas.length; i++) {
      suraContent = "$suraContent[{$i +1}] ${suraAyas[i]}";
    }
    content = suraContent;
    setState(() {});
  }
}
