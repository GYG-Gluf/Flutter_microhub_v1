import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class OfferPercentBuilder extends StatelessWidget {
  const OfferPercentBuilder({
    super.key,
    required this.percent,
    required this.isActive,
    this.size = AppSize.s55,
  });
  final double percent;
  final bool isActive;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(AppPadding.p9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s20),
        color: isActive ? ColorManager.primary : ColorManager.grey2,
      ),
      child: FittedBox(
        child: Text(
          percentString,
          style:
              context.textTheme.titleLarge?.copyWith(color: ColorManager.white),
        ),
      ),
    );
  }

  String get percentString => "${(percent * 100).ceil()}%";
}
