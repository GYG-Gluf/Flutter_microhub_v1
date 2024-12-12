import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';

class AppButton extends StatelessWidget {
  const AppButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.background,
      this.textColor,
      this.textStyle});
  final String text;
  final VoidCallback? onPressed;
  final Color? background;
  final Color? textColor;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: onPressed,
        /* ------------------------------ Button Style ------------------------------ */
        style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
              backgroundColor:
                  WidgetStatePropertyAll(background ?? ColorManager.primary),
            ),
        /* --------------------------- Text Content Style --------------------------- */
        child: FittedBox(
          child: Text(
            text,
            style: textStyle ??
                Theme.of(context)
                    .elevatedButtonTheme
                    .style
                    ?.textStyle
                    ?.resolve({})?.copyWith(
                  color: textColor,
                ),
          ),
        ),
      ),
    );
  }
}
