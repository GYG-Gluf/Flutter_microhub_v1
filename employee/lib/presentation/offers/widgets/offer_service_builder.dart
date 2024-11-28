import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../domain/models/backend_models.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';

class OfferServiceBuilder extends StatelessWidget {
  const OfferServiceBuilder({super.key, required this.service});
  final SystemService service;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      isThreeLine: true,
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(),
      leading: Container(
        padding: const EdgeInsets.all(AppPadding.p10),
        decoration: BoxDecoration(
          color: ColorManager.grey1,
          borderRadius: BorderRadius.circular(AppSize.s10),
        ),
        child: SvgPicture.asset(
          SvgAssets.sparkle,
          height: AppSize.s30,
        ),
      ),
      title: Text(service.enName),
      subtitle: Text("${service.duration.inMinutes} ${AppStrings.minute.tr()}"),
      trailing: Text(
        "${service.price} ${AppStrings.sar.tr()}",
        style: context.textTheme.titleSmall,
      ),
    );
  }
}
