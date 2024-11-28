import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class RegisterLoginSwitch extends StatelessWidget {
  const RegisterLoginSwitch(
      {super.key,
      required this.index,
      required this.sliderWidth,
      required this.onChange});
  final int index;
  final double sliderWidth;
  final Function(int index) onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p5),
      constraints: const BoxConstraints(
        maxWidth: AppConstants.maxScreenWidth,
        maxHeight: AppSize.s60,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s40),
        color: ColorManager.grey1,
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: index == 0
                ? AlignmentDirectional.centerStart
                : AlignmentDirectional.centerEnd,
            duration: const Duration(milliseconds: 250),
            child: Container(
              padding: const EdgeInsets.all(AppPadding.p15),
              constraints: const BoxConstraints(
                  maxWidth: AppConstants.maxScreenWidth / 2),
              height: AppSize.s50,
              width: sliderWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSize.s40),
                color: ColorManager.white,
              ),
            ),
          ),

          /* ----------------------------- Buttons Builder ----------------------------- */
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onChange(0),
                  child: _SwitchButtonBuilder(
                    text: AppStrings.login.tr(),
                    selected: index == 0,
                  ),
                ),
              ),
              const Expanded(
                child: SizedBox(),
                // child: GestureDetector(
                //   onTap: () => onChange(1),
                //   child: _SwitchButtonBuilder(
                //     text: AppStrings.register.tr(),
                //     selected: index >= 1,
                //   ),
                // ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwitchButtonBuilder extends StatelessWidget {
  const _SwitchButtonBuilder({required this.text, required this.selected});
  final String text;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s40),
        color: ColorManager.transparent,
      ),
      child: FittedBox(
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
                color: selected ? ColorManager.primary : ColorManager.grey2),
          ),
        ),
      ),
    );
  }
}
