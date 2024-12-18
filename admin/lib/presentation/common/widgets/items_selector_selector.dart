import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import '../../resources/font_manager.dart';
import '../../resources/values_manager.dart';

class ItemsSelectorBuilder<T> extends StatefulWidget {
  const ItemsSelectorBuilder({
    super.key,
    required this.title,
    required this.values,
    required this.selected,
    required this.textBuilder,
    required this.onSave,
    this.singleSelection = false,
  });
  final List<T> values;
  final List<T> selected;
  final String title;

  final bool singleSelection;
  final String Function(T) textBuilder;
  final Function(List<T>) onSave;
  @override
  State<ItemsSelectorBuilder> createState() => _ItemsSelectorBuilderState<T>();
}

class _ItemsSelectorBuilderState<T> extends State<ItemsSelectorBuilder<T>> {
  late final List<T> items;
  late final List<T> selectedItems;
  @override
  void initState() {
    super.initState();
    items = widget.values;
    selectedItems = widget.selected.toList();
  }

  addItem(T branch) => setState(() {
        if (widget.singleSelection) {
          selectedItems.clear();
        }
        selectedItems.add(branch);
      });

  removeItem(T branch) => setState(() {
        selectedItems.remove(branch);
      });

  @override
  Widget build(BuildContext context) {
    return Form(
      // onPopInvoked: (_) => widget.onSave(selectedItems),
      child: Scaffold(
        body: ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p20,
            vertical: AppPadding.p40,
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            /* -------------------------------------------------------------------------- */
            /*                                   AppBar                                   */
            /* -------------------------------------------------------------------------- */
            AppBar(
              title: Text(widget.title),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  onPressed: () {
                    widget.onSave(selectedItems);
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.check_rounded),
                ),
              ],
            ),
            AppSize.s30.height,
            /* -------------------------------------------------------------------------- */
            /*                               Items Selector                               */
            /* -------------------------------------------------------------------------- */
            ...items.map(
              (T u) => Padding(
                padding: const EdgeInsets.only(bottom: AppPadding.p10),
                child: _ListItemBuilder(
                  radio: widget.singleSelection,
                  text: widget.textBuilder(u),
                  onTap: () =>
                      selectedItems.contains(u) ? removeItem(u) : addItem(u),
                  isSelected: selectedItems.contains(u),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _ListItemBuilder extends StatelessWidget {
  const _ListItemBuilder({
    required this.text,
    required this.isSelected,
    required this.onTap,
    this.radio = false,
  });
  final String text;
  final VoidCallback onTap;
  final bool isSelected;
  final bool radio;

  @override
  Widget build(BuildContext context) {
    if (radio) {
      return RadioListTile(
        value: isSelected,
        groupValue: true,
        onChanged: (_) => onTap.call(),
        title: Text(
          text,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeightManager.semiBold,
            fontFamily: FontConstants.cairo,
          ),
        ),
      );
    }
    return CheckboxListTile(
      selected: true,
      value: isSelected,
      onChanged: (_) => onTap.call(),
      title: Text(
        text,
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeightManager.medium,
          fontFamily: FontConstants.cairo,
        ),
      ),
    );
  }
}
