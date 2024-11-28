import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/price_discount_builder.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../resources/assets_manager.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/values_manager.dart';
import '../../edit_offer/view/edit_offer_view.dart';
import '../../widgets/offer_percentage_builder.dart';
import '../../widgets/offer_service_builder.dart';
import '../cubit/offer_details_cubit.dart';
import '../cubit/offer_details_states.dart';

class SharableOfferDetailsView extends StatelessWidget {
  const SharableOfferDetailsView({
    super.key,
    required this.offer,
    required this.onEditOffer,
    required this.switchOfferActive,
    required this.onDeleteOffer,
  });

  final Offer offer;
  final Function(Offer) onEditOffer;
  final Function(Offer) switchOfferActive;
  final Function(BuildContext, Offer) onDeleteOffer;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SharableOfferDetailsCubit(
        offer,
        onEditOffer,
        switchOfferActive,
        onDeleteOffer,
      ),
      child: const _SharableOfferDetailsViewBuilder(),
    );
  }
}

class _SharableOfferDetailsViewBuilder extends StatelessWidget {
  const _SharableOfferDetailsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SharableOfferDetailsCubit, SharableOfferDetailsStates>(
      builder: (context, state) {
        final cubit = SharableOfferDetailsCubit.get(context);
        return Scaffold(
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
            children: [
              /* -------------------------------------------------------------------------- */
              /*                                   App BAr                                  */
              /* -------------------------------------------------------------------------- */
              AppBar(
                title: Text(AppStrings.offer.tr()),
                actions: Constants.role == UserRole.ACCOUNTANT
                    ? null
                    : [
                        IconButton(
                          onPressed: () => cubit.deleteOffer(context),
                          icon: const Icon(
                            CupertinoIcons.delete,
                            color: ColorManager.red,
                          ),
                        ),
                        AppSize.s10.width,
                        /* ------------------------------- Edit Offer ------------------------------- */
                        IconButton(
                          onPressed: () => showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            useSafeArea: true,
                            barrierColor: ColorManager.primary,
                            builder: (context) => EditSharableOfferView(
                              offer: cubit.offer,
                              onEditOffer: cubit.editOffer,
                            ),
                          ),
                          icon: SvgPicture.asset(SvgAssets.edit),
                        )
                      ],
              ),
              AppSize.s30.height,
              /* -------------------------------------------------------------------------- */
              /*                                Active Switch                               */
              /* -------------------------------------------------------------------------- */
              _ActiveStatusBuilder(
                active: cubit.offer.isActive,
                onSwitch: Constants.role == UserRole.ACCOUNTANT
                    ? null
                    : cubit.switchActive,
              ),
              AppSize.s20.height,
              /* -------------------------------------------------------------------------- */
              /*           `                   Offer Details Row                             */
              /* -------------------------------------------------------------------------- */
              ListTile(
                shape: const RoundedRectangleBorder(),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: AppPadding.p10),
                /* --------------------------------- Leading -------------------------------- */
                leading: OfferPercentBuilder(
                  percent: cubit.offer.percentage,
                  isActive: cubit.offer.isActive,
                ),
                /* ---------------------------------- Title --------------------------------- */
                title: Text(cubit.offer.enName),
                /* -------------------------------- Sub Title ------------------------------- */
                subtitle: Text(
                  "${AppStrings.remainingTime.tr()} ${cubit.offer.endDateTime.remainingTime}",
                ),
                /* -------------------------------- Trailiing ------------------------------- */
                trailing: PriceDiscountBuilder(
                  price: cubit.offer.totalPrice,
                  discountPercent: cubit.offer.percentage,
                ),
              ),
              const HorizontalSeperator(),
              /* -------------------------------------------------------------------------- */
              /*                                  Branches                                  */
              /* -------------------------------------------------------------------------- */
              if (cubit.offer.branches.isNotEmpty) ...[
                _SharableOfferDetailsRow(
                  svg: SvgAssets.locationPin,
                  titelOne: AppStrings.addBranch.tr(),
                  valueOne: cubit.offer.branches
                      .map((b) => b.name)
                      .reduce((a, b) => "$a  -  $b"),
                ),
                const HorizontalSeperator(),
              ],
              /* -------------------------------- Calendar -------------------------------- */
              _SharableOfferDetailsRow(
                svg: SvgAssets.calendarCheck,
                titelOne: AppStrings.startDate.tr(),
                valueOne: IntlFormatter.dateFormat(cubit.offer.startDateTime),
                titelTwo: AppStrings.endDate.tr(),
                valueTwo: IntlFormatter.dateFormat(cubit.offer.endDateTime),
              ),
              const HorizontalSeperator(),
              /* -------------------------------- Time -------------------------------- */
              _SharableOfferDetailsRow(
                svg: SvgAssets.alarm,
                titelOne: AppStrings.startTime.tr(),
                valueOne: IntlFormatter.timeFormat(cubit.offer.startDateTime),
                titelTwo: AppStrings.endTime.tr(),
                valueTwo: IntlFormatter.timeFormat(cubit.offer.endDateTime),
              ),
              const HorizontalSeperator(),
              AppSize.s10.height,
              /* -------------------------------------------------------------------------- */
              /*                                  Services                                  */
              /* -------------------------------------------------------------------------- */
              if (cubit.offer.services.isNotEmpty) ...[
                Text(
                  AppStrings.services.tr(),
                  style: context.textTheme.headlineSmall,
                ),
                AppSize.s10.height,
                ...cubit.offer.services
                    .map((s) => OfferServiceBuilder(service: s)),
              ],
            ],
          ),
        );
      },
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                              Offer Details Row                             */
/* -------------------------------------------------------------------------- */
class _SharableOfferDetailsRow extends StatelessWidget {
  const _SharableOfferDetailsRow(
      {required this.svg,
      required this.titelOne,
      required this.valueOne,
      this.titelTwo,
      this.valueTwo});
  final String svg;
  final String titelOne;
  final String valueOne;
  final String? titelTwo;
  final String? valueTwo;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          svg,
          height: AppSize.s30,
        ),
        AppSize.s10.width,
        /* ------------------------------- First Part ------------------------------- */
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titelOne,
                style: context.textTheme.labelMedium,
              ),
              AppSize.s5.height,
              Text(
                valueOne,
                style: context.textTheme.titleMedium,
              ),
            ],
          ),
        ),

        /* ------------------------------- Secint Part ------------------------------ */
        if (titelTwo != null) ...[
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titelTwo!,
                  style: context.textTheme.labelMedium,
                ),
                AppSize.s5.height,
                Text(
                  valueTwo.orEmpty(),
                  style: context.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                Active Status                               */
/* -------------------------------------------------------------------------- */
class _ActiveStatusBuilder extends StatelessWidget {
  const _ActiveStatusBuilder(
      {super.key, required this.active, required this.onSwitch});
  final bool active;
  final VoidCallback? onSwitch;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p12,
        vertical: AppPadding.p7,
      ),
      decoration: BoxDecoration(
          color: ColorManager.offWhite,
          borderRadius: BorderRadius.circular(
            AppSize.s10,
          )),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "◉ ${(active ? AppStrings.active : AppStrings.inactive).tr()}",
              style: context.textTheme.bodyLarge?.copyWith(
                color: active ? ColorManager.green : ColorManager.grey2,
                fontWeight: FontWeightManager.semiBold,
              ),
            ),
          ),
          Switch.adaptive(
            activeColor: ColorManager.primary,
            inactiveThumbColor: ColorManager.grey2,
            value: active,
            onChanged: (_) => onSwitch?.call(),
          )
        ],
      ),
    );
  }
}
