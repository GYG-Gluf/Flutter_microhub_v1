import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/language_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class AdminPanelView extends StatelessWidget {
  const AdminPanelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.adminPanel.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
        children: [
          /* -------------------------------------------------------------------------- */
          /*                             Employee Positions                             */
          /* -------------------------------------------------------------------------- */
          GestureDetector(
            onTap: () => context.push(Routes.employeePositions),
            child: ExpansionTile(
              enabled: false,
              leading: SvgPicture.asset(SvgAssets.filter),
              title: Text(AppStrings.employeePosition.tr()),
            ),
          ),
          AppSize.s20.height,
          /* -------------------------------------------------------------------------- */
          /*                               Employee Types                               */
          /* -------------------------------------------------------------------------- */
          GestureDetector(
            onTap: () => context.push(Routes.employeeTypes),
            child: ExpansionTile(
              enabled: false,
              leading: SvgPicture.asset(SvgAssets.sparkle),
              title: Text(AppStrings.employeeTypes.tr()),
            ),
          ),
          AppSize.s20.height,
          /* -------------------------------------------------------------------------- */
          /*                               Payment Methods                              */
          /* -------------------------------------------------------------------------- */
          GestureDetector(
            onTap: () => context.push(Routes.paymentTypes),
            child: ExpansionTile(
              enabled: false,
              leading: SvgPicture.asset(SvgAssets.creditCard),
              title: Text(AppStrings.paymentsMethods.tr()),
            ),
          ),
          AppSize.s20.height,
          /* -------------------------------------------------------------------------- */
          /*                               Language Switch                              */
          /* -------------------------------------------------------------------------- */
          ExpansionTile(
            leading: SvgPicture.asset(SvgAssets.earth),
            title: Text(AppStrings.language.tr()),
            children: instance<SystemLookUp>()
                .languages
                .map(
                  (item) => RadioListTile(
                    title: Text(
                      item.name,
                      style: context.textTheme.bodyMedium,
                    ),
                    value: item.id,
                    groupValue: AppConstants.isArabic ? 1 : 2,
                    onChanged: (_) {
                      context.setLocale(item.local);
                      AppCubit.get(context).onSwitchLanguage(
                        context,
                        item.id == 1
                            ? LanguageType.ARABIC
                            : LanguageType.ENGLISH,
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
