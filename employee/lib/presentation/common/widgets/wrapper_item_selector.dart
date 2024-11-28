import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class WrapperItemSelector extends StatelessWidget {
  const WrapperItemSelector(
      {super.key, required this.text, required this.onRemove});
  final String text;
  final VoidCallback? onRemove;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p10),
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(
          AppSize.s20,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          /* --------------------------- Give Text Safe Area -------------------------- */
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: _getWidth(context),
            ),
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onRemove != null) ...[
            AppSize.s10.width,
            /* ------------------------------ Remove Button ----------------------------- */
            GestureDetector(
              onTap: onRemove,
              child: const Icon(
                Icons.close_rounded,
                color: ColorManager.red,
              ),
            ),
          ],
        ],
      ),
    );
  }

  double _getWidth(BuildContext context) {
    final maxWidth = AppConstants.maxScreenWidth.w;
    if (context.screen.width <= maxWidth) {
      return context.screen.width - AppSize.s100;
    } else {
      return maxWidth - AppSize.s100;
    }
  }
}
