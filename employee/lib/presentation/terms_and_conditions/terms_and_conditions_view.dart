import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';

import '../resources/constants_manager.dart';
import '../resources/strings_manager.dart';
import '../resources/values_manager.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /* -------------------------------------------------------------------------- */
      /*                                   App Bar                                  */
      /* -------------------------------------------------------------------------- */
      appBar: AppBar(
        leadingWidth: AppSize.s70,
        leading: Padding(
          padding: EdgeInsets.only(
            right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
            left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
          ),
          child: const BackButton(),
        ),
        title: Text(AppStrings.termsAndConditions.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p20,
          vertical: AppPadding.p40,
        ),
        children: [
          Text(
            AppStrings.terms.tr(),
            style: context.textTheme.headlineSmall,
          ),
          AppSize.s20.height,
          Text(
            _demoData,
            style: context.textTheme.labelMedium,
          ),
          /* ------------------------------------ - ----------------------------------- */
          AppSize.s40.height,
          Text(
            AppStrings.conditions.tr(),
            style: context.textTheme.headlineSmall,
          ),
          AppSize.s20.height,
          Text(
            _demoData,
            style: context.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

String get _demoData =>
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.";
