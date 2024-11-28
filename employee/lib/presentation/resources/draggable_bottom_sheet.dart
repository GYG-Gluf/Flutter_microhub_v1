import 'package:flutter/material.dart';

import 'values_manager.dart';

class AppDraggableSheet extends StatelessWidget {
  const AppDraggableSheet({
    super.key,
    required this.children,
    this.initChildSize = 1,
    this.padding,
  });
  final List<Widget> children;
  final double initChildSize;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      builder: (context, controller) => ListView(
        physics: const BouncingScrollPhysics(),
        padding: padding ??
            const EdgeInsets.symmetric(
              horizontal: AppPadding.p10,
              vertical: AppPadding.p20,
            ),
        controller: controller,
        children: children,
      ),
    );
  }
}
