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

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.settings.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
        children: [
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
