import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/auth/widgets/header_title.dart';
import 'package:flutter/material.dart';

import '../../common/widgets/language_switcher.dart';
import '../../resources/language_manager.dart';
import '../../resources/values_manager.dart';

class AuthLayoutHeader extends StatelessWidget {
  const AuthLayoutHeader({
    super.key,
    required this.controller,
    required this.titles,
    required this.isArabic,
    required this.onSwitchLanguage,
  });
  final Function(BuildContext, LanguageType) onSwitchLanguage;
  final bool isArabic;
  final PageController controller;
  final List<AuthTitleHeader> titles;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p20,
        vertical: AppPadding.p40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          /* ----------------------------- Language Switch ---------------------------- */
          AppLanguageSwitch(
            isArabic: isArabic,
            onSwitchLanguage: onSwitchLanguage,
          ),
          AppSize.s20.height,

          /* -------------------------- Header Titles Builder ------------------------- */
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: AppSize.s110,
            ),
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: controller,
              children: titles,
            ),
          )
        ],
      ),
    );
  }
}
