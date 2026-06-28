import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/reservations/reservation_details/widgets/reservation_service_builder.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';

import '../../../resources/values_manager.dart';

class CouponDetailsBuilder extends StatelessWidget {
  const CouponDetailsBuilder({super.key, required this.coupon});
  final GiftCoupon coupon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p20,
          vertical: AppPadding.p20,
        ),
        children: [
          AppBar(
            title: Text(AppStrings.coupon.tr()),
          ),
          const SizedBox(height: AppSize.s20),
          ListTile(
            title: Text((coupon.ownedBy?.fullName).orEmpty()),
            subtitle: Text(AppStrings.customerDetails.tr()),
          ),
          const SizedBox(height: AppSize.s20),
          /* -------------------------------------------------------------------------- */
          /*                             Available Services                             */
          /* -------------------------------------------------------------------------- */
          Text(
            AppStrings.availableServices.tr(),
            style: context.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSize.s20),
          for (var service in coupon.leftServices ?? []) // ignore: dead_null_aware_expression
            ReservationServiceBuilder(
              service: service,
              showPrice: false,
            ),
          const SizedBox(height: AppSize.s20),
          /* -------------------------------------------------------------------------- */
          /*                               Taken Services                               */
          /* -------------------------------------------------------------------------- */
          Text(
            AppStrings.takenServices.tr(),
            style: context.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSize.s20),
          for (var service in coupon.usedServices ?? []) // ignore: dead_null_aware_expression
            ReservationServiceBuilder(
              service: service,
              showPrice: false,
            ),
        ],
      ),
    );
  }
}
