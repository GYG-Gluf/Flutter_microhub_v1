import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../resources/font_manager.dart';
import '../../resources/values_manager.dart';

class PriceDiscountBuilder extends StatelessWidget {
  const PriceDiscountBuilder(
      {super.key,
      required this.price,
      required this.discountPercent,
      this.hozontalAlignment = CrossAxisAlignment.end});
  final double price;
  final double discountPercent;
  final CrossAxisAlignment hozontalAlignment;

  double get priceAfterDiscount => (price - (price * discountPercent)).fixed(2);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: hozontalAlignment,
      children: [
        Text(
          priceAfterDiscount.toString(),
          style: context.textTheme.headlineSmall,
        ),
        AppSize.s5.height,
        Text(
          price.fixed(2).toString(),
          style: context.textTheme.labelMedium?.copyWith(
            decoration: TextDecoration.lineThrough,
            fontSize: FontSize.s15.sp,
          ),
        ),
      ],
    );
  }
}
