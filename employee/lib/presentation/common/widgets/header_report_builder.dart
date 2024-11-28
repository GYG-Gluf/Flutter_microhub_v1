import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';

class ExpantionReportBuilder extends StatelessWidget {
  const ExpantionReportBuilder({
    super.key,
    required this.isLoading,
    required this.title,
    required this.value,
    this.color,
    this.showCurrency = false,
    this.children,
  });
  final bool isLoading;
  final String title;
  final String value;
  final Color? color;
  final bool showCurrency;
  final List<Widget>? children;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      collapsedBackgroundColor: ColorManager.white,
      title: _HeaderDesignBuilder(
        isLoading: isLoading,
        title: title,
        value: value,
        color: color,
        showCurrency: showCurrency,
      ),
      trailing: children == null ? const SizedBox() : null,
      /* -------------------------------------------------------------------------- */
      /*                              Children Builder                              */
      /* -------------------------------------------------------------------------- */
      children: children
              ?.map(
                (item) => Container(
                  padding: const EdgeInsets.all(AppPadding.p5),
                  margin: const EdgeInsets.only(bottom: AppMargin.m10),
                  decoration: BoxDecoration(
                    color: ColorManager.white,
                    borderRadius: BorderRadius.circular(AppSize.s10),
                  ),
                  child: item,
                ),
              )
              .toList() ??
          [],
    );
  }
}

class DoubleExpantionReportBuilder extends StatelessWidget {
  const DoubleExpantionReportBuilder({
    super.key,
    required this.isLoading,
    required this.title1,
    required this.value1,
    this.color1,
    required this.title2,
    required this.value2,
    this.color2,
    this.showCurrency = false,
    this.children,
  });
  final bool isLoading;
  final String title1;
  final String value1;
  final Color? color1;
  final String title2;
  final String value2;
  final Color? color2;
  final List<Widget>? children;
  final bool showCurrency;
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      collapsedBackgroundColor: ColorManager.white,
      title: Row(
        children: [
          Expanded(
            child: _HeaderDesignBuilder(
              isLoading: isLoading,
              color: color1,
              title: title1,
              value: value1,
              showCurrency: showCurrency,
            ),
          ),
          Container(
            height: AppSize.s20,
            width: AppSize.s0_5,
            color: ColorManager.grey1,
            margin: const EdgeInsets.symmetric(horizontal: AppMargin.m5),
          ),
          Expanded(
            child: _HeaderDesignBuilder(
              isLoading: isLoading,
              color: color2,
              title: title2,
              value: value2,
              showCurrency: showCurrency,
            ),
          ),
        ],
      ),
      trailing: children == null ? const SizedBox() : null,
      /* -------------------------------------------------------------------------- */
      /*                              Children Builder                              */
      /* -------------------------------------------------------------------------- */
      children: children
              ?.map(
                (item) => Container(
                  padding: const EdgeInsets.all(AppPadding.p5),
                  margin: const EdgeInsets.only(bottom: AppMargin.m10),
                  decoration: BoxDecoration(
                    color: ColorManager.white,
                    borderRadius: BorderRadius.circular(AppSize.s10),
                  ),
                  child: item,
                ),
              )
              .toList() ??
          [],
    );
  }
}

class _HeaderDesignBuilder extends StatelessWidget {
  const _HeaderDesignBuilder({
    super.key,
    required this.isLoading,
    required this.title,
    required this.value,
    this.color,
    this.showCurrency = true,
  });
  final bool isLoading;
  final String title;
  final String value;
  final Color? color;
  final bool showCurrency;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: color ?? ColorManager.lightGreen,
          radius: AppSize.s30,
          child: Image.asset(
            IconsAssets.analysis,
            height: AppSize.s25,
            fit: BoxFit.contain,
            color: ColorManager.white,
          ),
        ),
        AppSize.s10.width,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ConditionalBuilder(
                condition: isLoading,
                builder: (context) => ShimmerHelpers.getTextShimmer(
                  width: AppSize.s100,
                  align: Alignment.center,
                ),
                fallback: (context) => Text.rich(
                  TextSpan(
                    text: value,
                    style: context.textTheme.headlineSmall,
                    children: [
                      if (showCurrency)
                        TextSpan(
                          text: " ${AppStrings.sar.tr()}",
                          style: context.textTheme.labelMedium,
                        ),
                    ],
                  ),
                ),
              ),
              AppSize.s5.height,
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium,
              )
            ],
          ),
        ),
      ],
    );
  }
}
