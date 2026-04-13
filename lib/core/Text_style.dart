import 'package:flutter/cupertino.dart';

import 'App_Color.dart';

abstract class TextStyles {
  static TextStyle largeTitle({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 24,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle mediumTitle({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 22,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle smallTitle({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 20,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle largeLabel({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 22,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle mediumLabel({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 20,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle smallLabel({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 18,
      color: textColor,
      fontWeight: FontWeight.w900,
      fontFamily: 'janna',
    );
  }

  static TextStyle largeBody({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 16,
      color: textColor,
      fontWeight: FontWeight.w600,
      fontFamily: 'janna',
    );
  }

  static TextStyle mediumBody({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 14,
      color: textColor,
      fontWeight: FontWeight.w600,
      fontFamily: 'janna',
    );
  }

  static TextStyle smallBody({Color textColor = AppColor.gold}) {
    return TextStyle(
      fontSize: 12,
      color: textColor,
      fontWeight: FontWeight.w600,
      fontFamily: 'janna',
    );
  }
}
