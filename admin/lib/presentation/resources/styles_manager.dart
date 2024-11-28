import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/material.dart';

import 'constants_manager.dart';
import 'font_manager.dart';

const double kDefaultTextHeight = 1.2;

TextStyle _getTextStyle(
  double fontSize,
  FontWeight fontWeight,
  Color color,
  double height,
  String fontFamily,
) {
  bool isAr = instance<AppPreferences>().isArabic;
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    fontFamily: isAr ? FontConstants.cairo : fontFamily,
    // letterSpacing: 0.02,
  );
}

// light

TextStyle getLightStyle({
  double fontSize = FontSize.s12,
  required Color color,
  String fontFamily = FontConstants.poppinsFamily,
  double height = kDefaultTextHeight,
}) {
  return _getTextStyle(
      fontSize, FontWeightManager.light, color, height, fontFamily);
}

// regular

TextStyle getRegularStyle({
  double fontSize = FontSize.s12,
  required Color color,
  String fontFamily = FontConstants.poppinsFamily,
  double height = kDefaultTextHeight,
}) {
  return _getTextStyle(
      fontSize, FontWeightManager.regular, color, height, fontFamily);
}

// medium

TextStyle getMediumStyle({
  double fontSize = FontSize.s12,
  required Color color,
  String fontFamily = FontConstants.poppinsFamily,
  double height = kDefaultTextHeight,
}) {
  return _getTextStyle(
      fontSize, FontWeightManager.medium, color, height, fontFamily);
}

// semi-bold

TextStyle getSemiBoldStyle({
  double fontSize = FontSize.s12,
  required Color color,
  String fontFamily = FontConstants.poppinsFamily,
  double height = kDefaultTextHeight,
}) {
  return _getTextStyle(
      fontSize, FontWeightManager.semiBold, color, height, fontFamily);
}

// bold

TextStyle getBoldStyle({
  double fontSize = FontSize.s12,
  required Color color,
  String fontFamily = FontConstants.poppinsFamily,
  double height = kDefaultTextHeight,
}) {
  return _getTextStyle(
      fontSize, FontWeightManager.bold, color, height, fontFamily);
}
