import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/cupertino.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';

class SelectedServicesInfoBuilder extends StatelessWidget {
  const SelectedServicesInfoBuilder({
    super.key,
    required this.servicesCount,
    required this.totalCost,
    this.totalBeforeDiscount,
    required this.totalPeriod,
  });
  final int servicesCount;
  final double totalCost;
  final double? totalBeforeDiscount;
  final Duration totalPeriod;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /* -------------------------------------------------------------------------- */
        /*                             Total Cost Builder                             */
        /* -------------------------------------------------------------------------- */
        if (totalBeforeDiscount != null)
          Text(
            totalBeforeDiscount!.toString(),
            style: context.textTheme.labelMedium?.copyWith(
              decoration: TextDecoration.lineThrough,
            ),
          ),
        Text.rich(
          TextSpan(
            style: context.textTheme.headlineSmall,
            text: "${totalCost == 0 ? AppStrings.free.tr() : totalCost} ",
            children: [
              if (totalCost > 0)
                TextSpan(
                  text: AppStrings.sar.tr(),
                  style: context.textTheme.bodySmall,
                ),
            ],
          ),
        ),
        AppSize.s5.height,
        /* -------------------------------------------------------------------------- */
        /*                              Services Details                              */
        /* -------------------------------------------------------------------------- */
        Text(
          "$servicesCount ${AppStrings.services.tr()} - $periodString",
          style: context.textTheme.bodySmall,
        ),
      ],
    );
  }

  String get periodString {
    if (totalPeriod.inMinutes >= 60) {
      final remaingMinutes = totalPeriod.inMinutes - (totalPeriod.inHours * 60);
      return "${totalPeriod.inHours}${remaingMinutes > 0 ? ".$remaingMinutes" : ""} ${AppStrings.hours.tr()}";
    }
    return "${totalPeriod.inMinutes} ${AppStrings.minute.tr()}";
  }
}
