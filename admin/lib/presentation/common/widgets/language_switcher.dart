import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/language_manager.dart';
import '../../resources/values_manager.dart';

class AppLanguageSwitch extends StatelessWidget {
  const AppLanguageSwitch(
      {super.key, required this.isArabic, required this.onSwitchLanguage});
  final bool isArabic;
  final Function(BuildContext, LanguageType) onSwitchLanguage;

  LanguageType _switchLanguage(BuildContext context) {
    final selectedLanguage =
        isArabic ? LanguageType.ENGLISH : LanguageType.ARABIC;
    context.setLocale(selectedLanguage.languageLocal);
    return selectedLanguage;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        // const _LogoBuilder(),
        Image.asset(ImageAssets.gehanLogo, width: AppSize.s100),

        const Spacer(),
        SizedBox(
          width: AppSize.s50,
          height: AppSize.s50,
          child: OutlinedButton(
            onPressed: () {
              final lang = _switchLanguage(context);
              onSwitchLanguage.call(context, lang);
            },
            child: FittedBox(
              child: Center(
                child: Text(isArabic ? "En" : "Ar"),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _LogoBuilder extends StatelessWidget {
  const _LogoBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: const AlwaysStoppedAnimation(350 / 360),
      child: Stack(
        alignment: Alignment.bottomLeft,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -AppSize.s5,
            right: -AppSize.s5,
            child: Container(
              padding: padding,
              decoration: decoration.copyWith(color: _backColor),
              child: Text(
                name,
                style: context.textTheme.labelSmall?.copyWith(
                  color: _backColor,
                ),
              ),
            ),
          ),
          Container(
            padding: padding,
            decoration: decoration,
            child: Text(
              name,
              style: context.textTheme.labelSmall?.copyWith(
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String get name => "Micro Hub";

  Color get _backColor => const Color(0xffffae58);
  EdgeInsets get padding => const EdgeInsets.symmetric(
        vertical: AppPadding.p5,
        horizontal: AppPadding.p10,
      );

  BoxDecoration get decoration => BoxDecoration(
        color: ColorManager.black,
        borderRadius: BorderRadius.circular(AppSize.s5),
      );
}
