import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../resources/assets_manager.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';

class ReservationSelectedService extends StatelessWidget {
  const ReservationSelectedService(
      {super.key,
      required this.service,
      required this.onRemove,
      this.leading,
      required this.showPrice});
  final SystemService service;
  final VoidCallback onRemove;
  final Widget? leading;
  final bool showPrice;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSize.s650),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        /* -------------------------------------------------------------------------- */
        /*                                   Leading                                  */
        /* -------------------------------------------------------------------------- */
        leading: leading ??
            Container(
              padding: const EdgeInsets.all(AppPadding.p10),
              decoration: BoxDecoration(
                color: ColorManager.offWhite,
                borderRadius: BorderRadius.circular(AppSize.s5),
              ),
              child: SvgPicture.asset(SvgAssets.sparkle),
            ),
        /* -------------------------------------------------------------------------- */
        /*                                    Title                                   */
        /* -------------------------------------------------------------------------- */
        title: Text(
          AppConstants.isArabic ? service.arName : service.enName,
        ),
        /* -------------------------------------------------------------------------- */
        /*                                  Sub Title                                 */
        /* -------------------------------------------------------------------------- */
        subtitle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(SvgAssets.alarm),
            AppSize.s5.width,
            Text(
              "${service.duration.inMinutes} ${AppStrings.minute.tr()}",
            ),
          ],
        ),
        /* -------------------------------------------------------------------------- */
        /*                                  Trailing                                  */
        /* -------------------------------------------------------------------------- */
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            /* -------------------------------------------------------------------------- */
            /*                                Service Cost                                */
            /* -------------------------------------------------------------------------- */
            if (showPrice)
              Text(
                "${service.price} ${AppStrings.sar.tr()}",
                style: context.textTheme.bodyMedium,
              ),
            /* -------------------------------------------------------------------------- */
            /*                            Remove Service Button                           */
            /* -------------------------------------------------------------------------- */
            SizedBox(
              height: AppSize.s35,
              child: IconButton(
                onPressed: onRemove,
                icon: const Icon(
                  CupertinoIcons.delete,
                  size: AppSize.s20,
                  color: ColorManager.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
