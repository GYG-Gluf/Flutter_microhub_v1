import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../../../common/widgets/app_button.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import 'selected_services_info.dart';

class ReservationButton extends StatelessWidget {
  const ReservationButton(
      {super.key,
      required this.servicesCount,
      required this.totalCost,
      this.totalBeforeDiscount,
      required this.isFree,
      required this.totalPeriod,
      required this.text,
      required this.onPressed});
  final int servicesCount;
  final double totalCost;
  final double? totalBeforeDiscount;
  final Duration totalPeriod;
  final String text;
  final bool isFree;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: AppButton(
            text: text,
            onPressed: onPressed,
          ),
        ),
        if (servicesCount > 0) ...[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: AppMargin.m10),
            height: AppSize.s40,
            width: AppSize.s0_5,
            color: ColorManager.grey2,
          ),
          Expanded(
            flex: 2,
            child: SelectedServicesInfoBuilder(
              servicesCount: servicesCount,
              totalBeforeDiscount: totalBeforeDiscount,
              totalCost: isFree ? 0 : totalCost,
              totalPeriod: totalPeriod,
            ),
          ),
        ]
      ],
    );
  }
}
