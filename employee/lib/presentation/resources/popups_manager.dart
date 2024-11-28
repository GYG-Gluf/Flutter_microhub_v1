import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';

import 'assets_manager.dart';
import 'color_manager.dart';
import 'strings_manager.dart';
import 'values_manager.dart';

class PopupsManager {
  static init() {
    EasyLoading.instance
      ..indicatorType = EasyLoadingIndicatorType.dualRing
      ..loadingStyle = EasyLoadingStyle.custom
      // ..indicatorSize = AppSize.s70
      ..radius = AppSize.s10
      ..maskType = EasyLoadingMaskType.black
      ..progressColor = ColorManager.primary
      ..indicatorColor = ColorManager.primary
      ..backgroundColor = ColorManager.white
      ..textColor = ColorManager.black
      ..userInteractions = false
      ..errorWidget = const Icon(
        Icons.error,
        color: ColorManager.red,
        size: AppSize.s60,
      )
      ..indicatorWidget = LoadingAnimationWidget.threeRotatingDots(
        color: ColorManager.primary,
        size: AppSize.s60,
      )
      ..dismissOnTap = true;
  }

  static void showLoadingDialog() {
    EasyLoading.show(status: AppStrings.loading.tr(), dismissOnTap: false);
  }

  static void showSuccessDialog(String message) {
    EasyLoading.showSuccess(message);
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }

  static showExceptionDialog(String message) {
    dismiss();

    EasyLoading.showError(
      message,
      duration: const Duration(seconds: 20),
      dismissOnTap: true,
    );
  }
}
