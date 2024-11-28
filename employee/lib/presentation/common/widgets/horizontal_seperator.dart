import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class HorizontalSeperator extends StatelessWidget {
  const HorizontalSeperator({super.key,  this.margin=AppMargin.m10});
  final double margin;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.s1,
      width: double.infinity,
      margin:  EdgeInsets.symmetric(vertical: margin),
      color: ColorManager.grey1,
    );
  }
}
