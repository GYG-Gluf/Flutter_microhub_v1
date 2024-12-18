import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/mapper/backend_mapper.dart';
import 'package:easybook/main.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemsSlidingSelector<T> extends StatelessWidget {
  const ItemsSlidingSelector({
    super.key,
    required this.selected,
    required this.children,
    required this.onChange,
    required this.textBuilder,
    this.selectAll,
    this.onSelectAll,
  });
  final T? selected;
  final List<T> children;
  final Function(T value) onChange;
  final String Function(T) textBuilder;
  final bool? selectAll;
  final VoidCallback? onSelectAll;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p5),
      constraints: const BoxConstraints(
        // maxWidth: AppConstants.maxScreenWidth,
        maxHeight: AppSize.s60,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s40),
        color: ColorManager.grey1,
      ),
      child: Stack(
        children: [
          /* ----------------------------- Buttons Builder ----------------------------- */
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (selectAll != null)
                GestureDetector(
                  onTap: onSelectAll,
                  child: _SwitchButtonBuilder(
                      text: AppStrings.all.tr(), selected: selectAll!),
                ),
              ...children.map(
                (e) => GestureDetector(
                  onTap: () => onChange(e),
                  child: _SwitchButtonBuilder(
                    text: textBuilder(e),
                    selected: selected == e,
                  ),
                ),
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
      padding: const EdgeInsets.all(AppPadding.p16),
      constraints: const BoxConstraints(minWidth: AppSize.s100),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s30),
        color: selected ? ColorManager.white : ColorManager.transparent,
      ),
      child: FittedBox(
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
              fontFamily: FontConstants.cairo,
              color: selected ? ColorManager.primary : ColorManager.grey2,
            ),
          ),
        ),
      ),
    );
  }
}
