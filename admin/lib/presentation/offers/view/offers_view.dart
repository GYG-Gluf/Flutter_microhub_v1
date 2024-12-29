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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../common/widgets/header_report_builder.dart';
import '../create_offer/view/create_offer_view.dart';
import '../cubit/offers_cubit.dart';
import '../cubit/offers_states.dart';
import '../widgets/offer_list_tile_builder.dart';

class OffersView extends StatelessWidget {
  const OffersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OffersCubit(
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..getOffers()
        ..getReport(),
      child: const _OffersViewBuilder(),
    );
  }
}

class _OffersViewBuilder extends StatelessWidget {
  const _OffersViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OffersCubit, OffersStates>(
      builder: (ctx, state) {
        final cubit = OffersCubit.get(ctx);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   AppBAr                                   */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit
              ..refresh()
              ..getReport(),
            child: CustomScrollView(
              // padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
              slivers: [
                /* -------------------------------------------------------------------------- */
                /*                                   App Bar                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.offers.tr()),
                    actions: Constants.role == UserRole.ACCOUNTANT
                        ? null
                        : [
                            IconButton(
                              onPressed: () => showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                isDismissible: false,
                                barrierColor: ColorManager.primary,
                                builder: (context) => CreateOfferView(
                                  onCreateType: cubit.onAddOffer,
                                ),
                              ),
                              icon: Image.asset(
                                IconsAssets.offer,
                                height: AppSize.s22,
                                color: ColorManager.primary,
                              ),
                            )
                          ],
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                   Report                                   */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: ExpantionReportBuilder(
                      isLoading: cubit.loadingRepoort,
                      title: AppStrings.totalRevenue.tr(),
                      value: cubit.totalRevenue.toString(),
                      children: [
                        for (var item in cubit.offersReport)
                          _OfferReportBuilder(
                            report: item,
                            value: item.totalRevenue.toString(),
                          )
                      ],
                    ),
                  ),
                ),
                // SliverToBoxAdapter(child: AppSize.s10.height),
                // /* -------------------------------------------------------------------------- */
                // /*                                 Search Bar                                 */
                // /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                //   sliver: SliverToBoxAdapter(
                //     child: TextField(
                //       decoration: InputDecoration(
                //         prefixIcon: const Icon(Ionicons.search_outline),
                //         labelText: AppStrings.search.tr(),
                //         hintText: AppStrings.searchHere.tr(),
                //       ),
                //     ),
                //   ),
                // ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                Items Builder                               */
                /* -------------------------------------------------------------------------- */
                if (!cubit.isLoading && cubit.availableOffers.isEmpty)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        AppSize.s50.height,
                        Icon(
                          Icons.tag,
                          size: AppSize.s50,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s20.height,
                        Text(
                          AppStrings.noOffers.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: cubit.isLoading ? 5.spMax : 2.5.spMax,
                    ),
                    itemCount: cubit.isLoading
                        ? cubit.availableOffers.length + 4
                        : cubit.availableOffers.length,
                    itemBuilder: (context, index) {
                      if (index > cubit.availableOffers.length - 1) {
                        return ShimmerHelpers.listTileLoading();
                      }

                      if (!cubit.isLoading &&
                          index == cubit.availableOffers.length - 2) {
                        cubit.getOffers();
                      }
                      return GestureDetector(
                        onTap: () => cubit.openOfferDetails(
                            context, cubit.availableOffers[index]),
                        child: OfferListItemBulder(
                          offer: cubit.availableOffers[index],
                          onSwitchActive: Constants.role == UserRole.ACCOUNTANT
                              ? null
                              : cubit.switchOfferActive,
                        ),
                      );
                    },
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

class _OfferReportBuilder extends StatelessWidget {
  const _OfferReportBuilder(
      {super.key, required this.report, required this.value});
  final OfferReport report;
  final String value;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      // isThreeLine: true,
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(),
      leading: Container(
        padding: const EdgeInsets.all(AppPadding.p10),
        decoration: BoxDecoration(
          color: ColorManager.grey1,
          borderRadius: BorderRadius.circular(AppSize.s10),
        ),
        child: SvgPicture.asset(
          SvgAssets.filter,
          height: AppSize.s30,
        ),
      ),
      title: Text(report.name),
      subtitle: Text("${AppStrings.usage.tr()} ${report.usageCount}"),
      trailing: Text(
        "$value ${AppStrings.sar.tr()}",
        style: context.textTheme.titleLarge,
      ),
    );
  }
}
