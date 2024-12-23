import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';
import 'items_selector_selector.dart';
import 'wrapper_item_selector.dart';

class ItemsFieldSelector<T> extends StatelessWidget {
  const ItemsFieldSelector({
    super.key,
    required this.fieldLabel,
    required this.values,
    required this.selected,
    required this.textBuilder,
    required this.onSave,
    this.onRemoveItem,
    this.singleSelection = false,
    this.showSelection = true,
    this.title,
    this.controller,
    this.fieldHint,
    this.validator,
    this.selectedBuilder,
    this.alignment,
  });
  final String fieldLabel;
  final String? fieldHint;
  final bool showSelection;
  final List<T> values;
  final List<T> selected;
  final String? title;
  final bool singleSelection;
  final String Function(T) textBuilder;
  final TextEditingController? controller;
  final Function(List<T>) onSave;
  final Widget Function(BuildContext, List<T>)? selectedBuilder;
  final Function(T)? onRemoveItem;
  final CrossAxisAlignment? alignment;

  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment ?? CrossAxisAlignment.start,
      children: [
        /* -------------------------------------------------------------------------- */
        /*                               Field Selector                               */
        /* -------------------------------------------------------------------------- */
        GestureDetector(
          onTap: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            barrierColor: ColorManager.primary,
            builder: (context) => ItemsSelectorBuilder<T>(
              title: title ?? fieldLabel,
              values: values,
              singleSelection: singleSelection,
              selected: selected,
              textBuilder: textBuilder,
              onSave: onSave,
            ),
          ),
          child: TextFormField(
            enabled: false,
            validator: validator,
            controller: controller,
            style: context.theme.inputDecorationTheme.labelStyle?.copyWith(
              height: 2,
              fontFamily: FontConstants.cairo,
            ),
            decoration: InputDecoration(
              labelText: fieldLabel,
              hintText: fieldHint ?? AppStrings.select.tr(),
              suffixIcon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: ColorManager.grey4,
              ),
            ),
          ),
        ),
        /* -------------------------------------------------------------------------- */
        /*                               Wrapper Builder                              */
        /* -------------------------------------------------------------------------- */

        if (selected.isNotEmpty && showSelection) ...[
          AppSize.s10.height,
          selectedBuilder?.call(context, selected) ??
              Wrap(
                spacing: AppSize.s10,
                runSpacing: AppSize.s10,
                children: selected
                    .map(
                      (s) => WrapperItemSelector(
                        text: textBuilder(s),
                        onRemove: onRemoveItem != null
                            ? () => onRemoveItem!(s)
                            : null,
                      ),
                    )
                    .toList(),
              ),
        ],
      ],
    );
  }
}
