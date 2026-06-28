import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ignore: unnecessary_import
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class OtpCodeField extends StatelessWidget {
  const OtpCodeField({
    super.key,
    required this.controller,
    required this.errorController,
    this.onCompleted,
    this.onChange,
  });
  final int _codeLen = 6;
  final void Function(String)? onCompleted;
  final void Function(String)? onChange;
  final StreamController<ErrorAnimationType> errorController;
  final TextEditingController controller;

  Color get _fieldColor => ColorManager.offWhite;

  @override
  Widget build(BuildContext context) {
    double screenWidth = _calcOtpFieldWidth(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Theme(
        data: ThemeData.light().copyWith(
          inputDecorationTheme:
              Theme.of(context).inputDecorationTheme.copyWith(filled: false),
        ),
        child: PinCodeTextField(
          length: _codeLen,
          controller: controller,
          pinTheme: PinTheme(
            shape: PinCodeFieldShape.underline,
            fieldOuterPadding:
                const EdgeInsets.symmetric(horizontal: AppPadding.p1),
            // borderWidth: AppSize.s0_6,
            borderRadius: BorderRadius.circular(AppSize.s5),
            // fieldHeight: AppSize.s50,
            fieldWidth: (screenWidth) / _codeLen - 15,
            errorBorderColor: ColorManager.red,
            disabledColor: _fieldColor,
            inactiveColor: _fieldColor,
            activeColor: ColorManager.primary.withValues(alpha: AppSize.s0_5),
            selectedColor: ColorManager.primary.withValues(alpha: AppSize.s0_5),
            selectedFillColor: _fieldColor,
            activeFillColor: _fieldColor,
            inactiveFillColor: _fieldColor,
          ),
          // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          enableActiveFill: true,
          obscureText: false,
          cursorColor: ColorManager.primary,
          animationType: AnimationType.fade,
          textStyle: Theme.of(context).textTheme.bodyLarge,
          animationDuration: const Duration(milliseconds: 300),
          keyboardType: TextInputType.phone,
          onChanged: onChange,
          onCompleted: onCompleted,
          appContext: context,
          errorAnimationController: errorController,
        ),
      ),
    );
  }
}

double _calcOtpFieldWidth(context) {
  double screenWidth = MediaQuery.of(context).size.width;
  screenWidth = screenWidth > AppSize.s400 ? AppSize.s400 : screenWidth;
  return screenWidth;
}
