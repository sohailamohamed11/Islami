import 'package:flutter/material.dart';
import '../../core/App_Color.dart';
import '../../model/hadeth_model.dart';
import '../widgets/contant_Details_widgets.dart';

class HadethDetailsScreen extends StatelessWidget {
  const HadethDetailsScreen({super.key});
  static const String routeName = ' hadeth Details Screen';

  @override
  Widget build(BuildContext context) {
    var hadeth = ModalRoute.of(context)?.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        title: Text('Hadeth Details'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColor.gold,
      ),
      body: ContantDetailsWidget(title: hadeth.title, content: hadeth.content),
    );
  }
}
