import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'color_manager.dart';
import 'values_manager.dart';

class DialogsHelper {
/* -------------------------------------------------------------------------- */
/*                            Show Edit Felid                                 */
/* -------------------------------------------------------------------------- */
  static Future<void> showEditFieldDialog(
    BuildContext context, {
    required String initialValue,
    required String title,
    required Function(String) onConfirm,
    String hintText = '',
    TextInputType inputType = TextInputType.text,
  }) async {
    final TextEditingController controller = TextEditingController(text: initialValue);

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: AppPadding.p20,
          right: AppPadding.p20,
          top: AppPadding.p20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + AppPadding.p20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSize.s20),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSize.s8),
                ),
              ),
              keyboardType: inputType,
            ),
            const SizedBox(height: AppSize.s20),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: AppStrings.cancel.tr(),
                    background: ColorManager.grey1,
                    textColor: ColorManager.grey4,
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ),
                const SizedBox(width: AppSize.s10),
                Expanded(
                  child: AppButton(
                    text: AppStrings.save.tr(),
                    onPressed: () {
                      onConfirm(controller.text);
                      Navigator.pop(ctx);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
/* -------------------------------------------------------------------------- */
/*                            Show Confirm                                    */
/* -------------------------------------------------------------------------- */
  static showActionConfirm(BuildContext context,
          {required String message, required VoidCallback onConfirm}) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p20,
            vertical: AppPadding.p40,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /* ---------------------------------- Alert --------------------------------- */
              Text(
                AppStrings.alert.tr(),
                style: context.textTheme.headlineMedium,
              ),
              const HorizontalSeperator(margin: AppMargin.m20),
              /* -------------------------------- Icon SVG -------------------------------- */
              AppSize.s20.height,
              Center(
                child: CircleAvatar(
                  radius: AppSize.s50,
                  backgroundColor: ColorManager.offWhite,
                  child: SvgPicture.asset(SvgAssets.scissorsRed),
                ),
              ),
              AppSize.s30.height,
              /* ---------------------------------- Title --------------------------------- */
              Center(
                child: Text(
                  AppStrings.sureToDoAction.tr(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeightManager.semiBold),
                ),
              ),
              AppSize.s10.height,
              /* ---------------------------------- Message --------------------------------- */
              Center(
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelMedium,
                ),
              ),
              AppSize.s30.height,
              /* -------------------------------------------------------------------------- */
              /*                                  Butttons                                  */
              /* -------------------------------------------------------------------------- */
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: AppButton(
                      text: AppStrings.no.tr(),
                      background: ColorManager.grey1,
                      textColor: ColorManager.grey4,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  AppSize.s10.width,
                  Expanded(
                    flex: 5,
                    child: AppButton(
                      text: AppStrings.confirm.tr(),
                      onPressed: () =>
                          {onConfirm.call(), Navigator.pop(context)},
                    ),
                  ),
                ],
              ),
              SafeArea(child: AppSize.s0.height),
            ],
          ),
        ),
      );
/* -------------------------------------------------------------------------- */
/*                            Show Duration Picker                            */
/* -------------------------------------------------------------------------- */
  static Future showDurationPicker(
    context, {
    Widget? title,
    Duration? initialValue,
    int minuteInterval = 15,
    Function(Duration)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    Duration currentValue = initialValue ?? const Duration();
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          onConfirm?.call(currentValue);
          Navigator.of(context).pop();
        },
        selector: CupertinoTimerPicker(
          mode: CupertinoTimerPickerMode.hm,
          minuteInterval: currentValue.inMinutes%minuteInterval == 0? minuteInterval : 1,
          initialTimerDuration: currentValue,
          onTimerDurationChanged: (value) {
            currentValue = value;
          },
        ),
      ),
    );
  }

/* -------------------------------------------------------------------------- */
/*                              Show Time Picker                              */
/* -------------------------------------------------------------------------- */
  static Future showTimePicker(
    context, {
    Widget? title,
    DateTime? initialValue,
    Function(DateTime)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    DateTime currentValue = initialValue ?? DateTime.now();
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          onConfirm?.call(currentValue);
          Navigator.of(context).pop();
        },
        selector: CupertinoDatePicker(
          itemExtent: AppSize.s60,
          initialDateTime: currentValue,
          backgroundColor: ColorManager.white,
          mode: CupertinoDatePickerMode.time,
          onDateTimeChanged: (value) => currentValue = value,
        ),
      ),
    );
  }

/* -------------------------------------------------------------------------- */
  /*                              Show Time Picker                              */
  /* -------------------------------------------------------------------------- */
  static Future showDateTimePicker(
    context, {
    Widget? title,
    DateTime? initialValue,
    Function(DateTime)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          if (initialValue != null) {
            onConfirm?.call(initialValue!);
          }
          Navigator.of(context).pop();
        },
        selector: CupertinoDatePicker(
          itemExtent: AppSize.s55,
          minimumDate: DateTime.now().subtract(
            Duration(seconds: DateTime.now().second),
          ),
          initialDateTime: initialValue,
          onDateTimeChanged: (DateTime value) {
            initialValue = value;
          },
        ),
      ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Show Date Picker                              */
  /* -------------------------------------------------------------------------- */
  static Future showDatePicker(
    context, {
    Widget? title,
    DateTime? initialValue,
    DateTime? minimum,
    Function(DateTime)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final minDate = DateTime.now().subtract(
      Duration(seconds: DateTime.now().second),
    );

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          initialValue ??= DateTime.now();
          onConfirm?.call(initialValue!);

          Navigator.of(context).pop();
        },
        selector: CupertinoDatePicker(
          itemExtent: AppSize.s55,
          mode: CupertinoDatePickerMode.date,
          minimumDate: minimum ??
              (initialValue != null && initialValue!.isBefore(minDate)
                  ? initialValue!.subtract(
                      const Duration(seconds: 1),
                    )
                  : minDate),
          initialDateTime: initialValue,
          onDateTimeChanged: (DateTime value) {
            initialValue = value;
          },
        ),
      ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Number Picker                               */
  /* -------------------------------------------------------------------------- */
  static Future showPercentagePicker(
    context, {
    Widget? title,
    Function(int)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    int initialValue = 0;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          onConfirm?.call(initialValue);
          Navigator.of(context).pop();
        },
        selector: CupertinoPicker.builder(
          itemExtent: AppSize.s50,
          childCount: 101,
          useMagnifier: true,
          magnification: 1.2,
          onSelectedItemChanged: (value) => initialValue = value,
          itemBuilder: (context, item) => Center(child: Text("$item %")),
        ),
      ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Number Picker                               */
  /* -------------------------------------------------------------------------- */
  static Future showNumbersPicker(
    context, {
    Widget? title,
    int? max,
    Function(int)? onConfirm,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    int initialValue = 0;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.white,
      builder: (ctx) => _SelectorViewBuilder(
        title: title,
        onConfirm: () {
          onConfirm?.call(initialValue);
          Navigator.of(context).pop();
        },
        selector: CupertinoPicker.builder(
          itemExtent: AppSize.s50,
          childCount: max,
          useMagnifier: true,
          magnification: 1.2,
          onSelectedItemChanged: (value) => initialValue = value,
          itemBuilder: (context, item) => Center(child: Text("$item")),
        ),
      ),
    );
  }
}

class _SelectorViewBuilder extends StatelessWidget {
  const _SelectorViewBuilder({
    this.title,
    required this.selector,
    required this.onConfirm,
  });
  final Widget? title;
  final Widget selector;
  final VoidCallback onConfirm;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /* ------------------------------ Title Builder ----------------------------- */
          if (title != null) ...[
            AppSize.s30.height,
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p20),
                child: title,
              ),
            ),
          ],
          /* ------------------------------ Date Selector ----------------------------- */

          SizedBox(
            height: MediaQuery.sizeOf(context).height / 4,
            child: selector,
          ),
          AppSize.s20.height,
          /* ----------------------------- Confirm Button ----------------------------- */
          Container(
            constraints: const BoxConstraints(maxWidth: AppSize.s250),
            child: AppButton(
              text: AppStrings.confirm.tr(),
              onPressed: onConfirm,
            ),
          ),
          AppSize.s20.height,
        ],
      ),
    );
  }
}
