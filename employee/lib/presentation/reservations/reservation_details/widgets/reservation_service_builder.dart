import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../resources/assets_manager.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';

class ReservationServiceBuilder extends StatelessWidget {
  const ReservationServiceBuilder(
      {super.key,
      required this.service,
      this.showPrice = true,
      this.showImage = true,
      this.enOnly = false,
      this.onTap,
      this.trailing});
  final SystemService service;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showPrice;
  final bool showImage;
  final bool enOnly;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(),
      /* -------------------------------------------------------------------------- */
      /*                                   Leading                                  */
      /* -------------------------------------------------------------------------- */
      leading: Container(
        clipBehavior: Clip.antiAlias,
        width: AppSize.s60,
        height: AppSize.s60,
        decoration: BoxDecoration(
          color: ColorManager.offWhite,
          borderRadius: BorderRadius.circular(AppSize.s10),
        ),
        child: showImage && service.imageUrl.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: service.imageUrl,
                fit: BoxFit.cover,
              )
            : Container(
                padding: const EdgeInsets.all(AppPadding.p10),
                child: SvgPicture.asset(SvgAssets.sparkle),
              ),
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
            "${service.duration.inMinutes} ${enOnly ? "Min": AppStrings.minute.tr()}",
          ),
        ],
      ),
      /* -------------------------------------------------------------------------- */
      /*                                  Trailing                                  */
      /* -------------------------------------------------------------------------- */
      trailing: trailing ??
          (showPrice
              ? Text(
                  "${service.price} ${AppStrings.sar.tr()}",
                  style: context.textTheme.bodyMedium,
                )
              : null),
    );
  }
}

class ServiceRootoshBuilder extends StatelessWidget {
  const ServiceRootoshBuilder(
      {super.key,
      required this.rootosh,
      this.trailing,
      this.onTap,
      this.subTitle});
  final Rootosh rootosh;
  final Widget? trailing;
  final VoidCallback? onTap;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
        margin: const EdgeInsets.only(bottom: AppMargin.m10),
        decoration: BoxDecoration(
          color: ColorManager.grey1,
          borderRadius: BorderRadius.circular(AppSize.s15),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          shape: const RoundedRectangleBorder(),
          /* -------------------------------------------------------------------------- */
          /*                                   Leading                                  */
          /* -------------------------------------------------------------------------- */
          leading: Container(
            padding: const EdgeInsets.all(AppPadding.p10),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(AppSize.s10),
            ),
            child: SvgPicture.asset(SvgAssets.sparkle),
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Title                                   */
          /* -------------------------------------------------------------------------- */
          title: Text(
            AppConstants.isArabic ? rootosh.arName : rootosh.enName,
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
                subTitle ??
                    "${AppStrings.expiresAt.tr()} ${rootosh.expirationDate.localFormat}",
              ),
            ],
          ),
          trailing: trailing,
        ),
      ),
    );
  }
}
