import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ionicons/ionicons.dart';

import '../../../domain/models/backend_models.dart';
import '../../common/widgets/price_discount_builder.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/values_manager.dart';
import 'offer_percentage_builder.dart';

class OfferListItemBulder extends StatelessWidget {
  const OfferListItemBulder(
      {super.key, required this.offer, required this.onSwitchActive});
  final Offer offer;
  final Function(Offer) onSwitchActive;
  double getItemWidth(BuildContext context) {
    double screenWidth = context.screen.width;
    bool exceed = screenWidth > AppConstants.maxScreenWidth;
    return exceed ? (screenWidth / 2) - 25 : screenWidth;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      /* -------------------------------- Decoration ------------------------------- */
      padding: const EdgeInsets.all(AppPadding.p15),
      margin: const EdgeInsets.only(bottom: AppMargin.m15),
      constraints: BoxConstraints(maxWidth: getItemWidth(context)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s15),
        color: offer.isActive ? ColorManager.lightPrimary : ColorManager.grey1,
      ),
      /* ------------------------------ Child Builder ----------------------------- */
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /* ----------------------------- Percent Builder ---------------------------- */
          OfferPercentBuilder(
            percent: offer.percentage,
            isActive: offer.isActive,
          ),
          AppSize.s6.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSize.s5.height,
                /* ------------------------------- Offer Name ------------------------------- */
                Text(
                  offerName,
                  style: context.textTheme.titleLarge,
                ),
                AppSize.s23.height,
                _OfferInfoBuilder(offer: offer),
              ],
            ),
          ),

          /* -------------------------------- Last Part ------------------------------- */
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              /* --------------------------------- Switch --------------------------------- */
              // SizedBox(
              //   width: AppSize.s50,
              //   child: FittedBox(
              //     child: Switch.adaptive(
              //       activeColor: ColorManager.primary,
              //       inactiveThumbColor: ColorManager.grey2,
              //       value: offer.isActive,
              //       onChanged: (_) => onSwitchActive.call(offer),
              //     ),
              //   ),
              // ),
              // AppSize.s10.height,
              PriceDiscountBuilder(
                discountPercent: offer.percentage,
                price: offer.totalPrice,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String get offerName => AppConstants.isArabic ? offer.arName : offer.enName;
}

class _OfferInfoBuilder extends StatelessWidget {
  const _OfferInfoBuilder({required this.offer});
  final Offer offer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _getComponent(
          context,
          icon: Ionicons.checkmark_done_sharp,
          title: "${offer.services.length}",
          value: AppStrings.services.tr(),
        ),
        AppSize.s5.height,
        _getComponent(
          context,
          icon: Ionicons.calendar_outline,
          title: AppStrings.remainingTime.tr(),
          value: offer.endDateTime.remainingTime,
        ),
      ],
    );
  }

  Widget _getComponent(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) =>
      Row(
        children: [
          Icon(
            icon,
            size: AppSize.s14,
          ),
          AppSize.s4.width,
          Expanded(
            child: Text.rich(
              TextSpan(
                text: "$title ",
                children: [
                  TextSpan(
                    text: value,
                    style: context.textTheme.labelSmall,
                  ),
                ],
              ),
              style: context.textTheme.titleSmall?.copyWith(
                fontSize: FontSize.s10.sp,
              ),
            ),
          ),
        ],
      );
}
