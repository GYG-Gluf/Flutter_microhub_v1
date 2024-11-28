import 'dart:ffi';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/price_discount_builder.dart';
import '../../../resources/font_manager.dart';
import '../../widgets/offer_percentage_builder.dart';
import '../../widgets/offer_service_builder.dart';
import '../cubit/select_offer_cubit.dart';
import '../cubit/select_offer_states.dart';
import '../../create_offer/view/create_offer_view.dart';
import '../../widgets/offer_list_tile_builder.dart';

class SelectSharableOfferView extends StatelessWidget {
  const SelectSharableOfferView({
    super.key,
    required this.branch,
    required this.onSelectSharableOffer,
  });
  final Branch branch;
  final Function(Offer) onSelectSharableOffer;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SelectSharableOfferCubit(
        instance(),
        branch,
        onSelectSharableOffer,
      )..getSelectSharableOffer(),
      child: const _SelectSharableOfferViewBuilder(),
    );
  }
}

class _SelectSharableOfferViewBuilder extends StatelessWidget {
  const _SelectSharableOfferViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectSharableOfferCubit, SelectSharableOfferStates>(
      builder: (ctx, state) {
        final cubit = SelectSharableOfferCubit.get(ctx);
        return Scaffold(
          floatingActionButton: cubit.selectedOffer == null
              ? null
              : FloatingActionButton.extended(
                  label: Text(AppStrings.selectOffer.tr()),
                  onPressed: () {
                    cubit.onSelectSharableOffer.call(cubit.selectedOffer!);
                    context.pop();
                  },
                ),
          /* -------------------------------------------------------------------------- */
          /*                                   AppBAr                                   */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () => cubit.getSelectSharableOffer(),
            child: CustomScrollView(
              // padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
              slivers: [
                /* -------------------------------------------------------------------------- */
                /*                                   App Bar                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverAppBar(title: Text(AppStrings.offers.tr())),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                 Search Bar                                 */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverToBoxAdapter(
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Ionicons.search_outline),
                        labelText: AppStrings.search.tr(),
                        hintText: AppStrings.searchHere.tr(),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                Items Builder                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverList.list(
                    children: List.generate(
                      cubit.isLoading
                          ? cubit.availableSelectSharableOffer.length + 4
                          : cubit.availableSelectSharableOffer.length,
                      (index) => index >
                              cubit.availableSelectSharableOffer.length - 1
                          ? ShimmerHelpers.listTileLoading()
                          : GestureDetector(
                              onTap: () => cubit.switchOfferSelection(
                                  cubit.availableSelectSharableOffer[index]),
                              child: _OfferListItemBulder(
                                offer:
                                    cubit.availableSelectSharableOffer[index],
                                selected: cubit.selectedOffer?.id ==
                                    cubit
                                        .availableSelectSharableOffer[index].id,
                                onSelection: () => cubit.switchOfferSelection(
                                    cubit.availableSelectSharableOffer[index]),
                              ),
                            ),
                    ),
                  ),
                ),
                const SliverSafeArea(
                  top: false,
                  sliver: SliverToBoxAdapter(child: SizedBox()),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OfferListItemBulder extends StatelessWidget {
  const _OfferListItemBulder(
      {super.key,
      required this.offer,
      required this.selected,
      required this.onSelection});
  final Offer offer;
  final VoidCallback onSelection;
  final bool selected;

  double getItemWidth(BuildContext context) {
    double screenWidth = context.screen.width;
    bool exceed = screenWidth > AppConstants.maxScreenWidth;
    return exceed ? (screenWidth / 2) - 25 : screenWidth;
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      enableFeedback: false,
      leading: Checkbox(
        value: selected,
        onChanged: (_) => onSelection(),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              offerName,
              style: context.textTheme.headlineSmall,
            ),
          ),
          PriceDiscountBuilder(
            discountPercent: offer.percentage,
            price: offer.totalPrice,
          ),
        ],
      ),
      subtitle: _OfferInfoBuilder(offer: offer),
      children: [
        /* -------------------------------------------------------------------------- */
        /*                                Offer Details                               */
        /* -------------------------------------------------------------------------- */
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            /* ----------------------------- Percent Builder ---------------------------- */
            OfferPercentBuilder(
              percent: offer.percentage,
              isActive: offer.isActive,
            ),
            // Expanded(
            //   child: PriceDiscountBuilder(
            //     discountPercent: offer.percentage,
            //     price: offer.totalPrice,
            //   ),
            // ),
          ],
        ),
        AppSize.s10.height,
        /* -------------------------------------------------------------------------- */
        /*                                  Services                                  */
        /* -------------------------------------------------------------------------- */
        ...offer.services.map((s) => OfferServiceBuilder(service: s)),
      ],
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
