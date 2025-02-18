import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

import '../../resources/strings_manager.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField(
      {super.key,
      required this.onChanged,
      this.initialValue,
      this.autoFocus,
      this.enabled,
      this.iconColor,
      this.cursorColor,
      this.hintColor});
  final String? initialValue;
  final bool? autoFocus;
  final bool? enabled;
  final Color? iconColor;
  final Color? hintColor;
  final Color? cursorColor;
  final Function(String) onChanged;

  @override
  _SearchTextFieldState createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.initialValue.orEmpty();
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    // Cancel the previous debounce if it exists
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    // Set a debounce to wait for the user to stop typing
    _debounce = Timer(const Duration(milliseconds: 300), () {
      // Call your search method here
      widget.onChanged(query);
      // print("Search query: $query");
      // Example: _search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        enabled: widget.enabled,
        onChanged: _onSearchChanged,
        autofocus: widget.autoFocus ?? false,
        cursorColor: widget.cursorColor,
        decoration: InputDecoration(
          prefixIcon: Icon(
            Ionicons.search_outline,
            color: widget.iconColor,
          ),
          hintStyle: context.theme.inputDecorationTheme.hintStyle
              ?.copyWith(color: widget.hintColor),
          labelText: AppStrings.search.tr(),
          hintText: AppStrings.searchHere.tr(),
        ),
      ),
    );
  }
}
