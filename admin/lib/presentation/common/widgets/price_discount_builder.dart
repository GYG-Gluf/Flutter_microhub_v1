import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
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

class PriceDiscountBuilderEditable extends StatefulWidget {
  const PriceDiscountBuilderEditable({
    super.key,
    required this.priceValue,
    required this.discountValue,
    required this.onDiscountChanged,
  });

  final String priceValue;
  final String discountValue;
  final ValueChanged<String> onDiscountChanged;

  @override
  State<PriceDiscountBuilderEditable> createState() =>
      _PriceDiscountBuilderEditableState();
}

class _PriceDiscountBuilderEditableState
    extends State<PriceDiscountBuilderEditable> {
  late TextEditingController priceController;
  late TextEditingController discountController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    priceController = TextEditingController(text: widget.priceValue);
    discountController = TextEditingController(text: widget.discountValue);

    discountController.addListener(_onDiscountChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    priceController.dispose();
    discountController.dispose();
    super.dispose();
  }

  void _onDiscountChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      widget.onDiscountChanged(discountController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    priceController = TextEditingController(text: widget.priceValue);
    discountController = TextEditingController(text: widget.discountValue);

    discountController.addListener(_onDiscountChanged);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Original Price Input
        TextFormField(
          controller: priceController,
          textInputAction: TextInputAction.next,
          keyboardType: TextInputType.number,
          enabled: false,
          decoration: InputDecoration(
            labelText: AppStrings.originalPrice.tr(),
          ),
        ),
        SizedBox(height: AppSize.s10.h),

        // Discount Percentage Input
        TextFormField(
          controller: discountController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: AppStrings.discountedPrice.tr(),
          ),
        ),
        SizedBox(height: AppSize.s20.h),

        // Calculated Price
        Builder(
          builder: (_) {
            final price = double.tryParse(priceController.text) ?? 0.0;
            final discount = double.tryParse(discountController.text) ?? 0.0;
            final priceAfterDiscount = price - discount;

            return Text(
              "${AppStrings.discountValue.tr()}: $priceAfterDiscount",
              style: Theme.of(context).textTheme.headlineSmall,
            );
          },
        ),
      ],
    );
  }
}
