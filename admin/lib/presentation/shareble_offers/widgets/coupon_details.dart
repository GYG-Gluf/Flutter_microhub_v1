import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/reservations/reservation_details/widgets/reservation_service_builder.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';

import '../../../domain/usecases/backend/orders/cancel_coupon_usecase.dart';
import '../../resources/values_manager.dart';

class CouponDetailsBuilder extends StatelessWidget {
  const CouponDetailsBuilder(
      {super.key, required this.coupon, required this.onCanceled});
  final GiftCoupon coupon;
  final VoidCallback onCanceled;

  cancelCoupon() {
    PopupsManager.showLoadingDialog();
    instance<CancelCouponUseCase>().execute(coupon.id).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (_) => {
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr()),
              onCanceled.call(),
            },
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: ClampingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p30,
          vertical: AppPadding.p40,
        ),
        children: [
          AppBar(
            title: Text(AppStrings.coupon.tr()),
          ),
          SizedBox(height: AppSize.s20),
          ListTile(
            title: Text((coupon.ownedBy?.fullName).orEmpty()),
            subtitle: Text(AppStrings.customerDetails.tr()),
          ),
          SizedBox(height: AppSize.s20),
          /* -------------------------------------------------------------------------- */
          /*                             Available Services                             */
          /* -------------------------------------------------------------------------- */
          Text(
            AppStrings.availableServices.tr(),
            style: context.textTheme.titleLarge,
          ),
          SizedBox(height: AppSize.s20),
          for (var service in coupon.leftServices)
            ReservationServiceBuilder(
              service: service,
              showPrice: false,
            ),
          SizedBox(height: AppSize.s20),
          /* -------------------------------------------------------------------------- */
          /*                               Taken Services                               */
          /* -------------------------------------------------------------------------- */
          if (coupon.usedServices.isNotEmpty)
            Text(
              AppStrings.takenServices.tr(),
              style: context.textTheme.titleLarge,
            ),
          SizedBox(height: AppSize.s20),
          for (var service in coupon.usedServices)
            ReservationServiceBuilder(
              service: service,
              showPrice: false,
            ),
          SizedBox(height: AppSize.s50),
          AppButton(
            text: AppStrings.canceled.tr(),
            background: ColorManager.red,
            onPressed: () {
              DialogsHelper.showActionConfirm(
                context,
                message: AppStrings.canceled.tr(),
                onConfirm: cancelCoupon,
              );
            },
          ),
        ],
      ),
    );
  }
}
