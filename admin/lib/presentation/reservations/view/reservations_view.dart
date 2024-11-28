import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../domain/models/backend_models.dart';
import '../../common/widgets/horizontal_seperator.dart';
import '../../common/widgets/items_sliding_selector.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../common/widgets/shimmers.dart';
import '../../filters/filters_view.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';
import '../cubit/reservations_cubit.dart';
import '../cubit/reservations_states.dart';

class ReservationsView extends StatelessWidget {
  const ReservationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationsCubit(
        instance(),
        instance(),
      )
        ..getBranches()
        ..getReservations(),
      child: const _ReservationsViewBuilder(),
    );
  }
}

class _ReservationsViewBuilder extends StatelessWidget {
  const _ReservationsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationsCubit, ReservationsStates>(
      builder: (context, state) {
        final cubit = ReservationsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */
          appBar: AppBar(
            title: Text(AppStrings.reservations.tr()),
            actions: [
              TextButton.icon(
                onPressed: () => context.push(
                  Routes.addReservation,
                  extra: [null, cubit.onAddReservation],
                ),
                label: Text(AppStrings.addReservation.tr()),
                icon: const Icon(CupertinoIcons.plus),
              ),
              AppSize.s10.width,
            ],
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async {
              cubit.onRefresh();
            },
            child: CustomScrollView(
              slivers: [
                /* -------------------------------------------------------------------------- */
                /*                               Branch Selector                              */
                /* -------------------------------------------------------------------------- */

                SliverToBoxAdapter(
                  child: ConditionalBuilder(
                    condition: cubit.loadingBranches,
                    builder: (context) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p15,
                        horizontal: AppPadding.p15,
                      ),
                      child: ShimmerHelpers.getFieldShimmer(
                          borderRadius: AppSize.s40),
                    ),
                    fallback: (context) => SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p15,
                        horizontal: AppPadding.p15,
                      ),
                      scrollDirection: Axis.horizontal,
                      child: ItemsSlidingSelector<Branch>(
                        children: cubit.availableBranches,
                        selected: cubit.selectedBranch,
                        onChange: cubit.onSelectBranch,
                        textBuilder: (b) => b.name,
                        selectAll: cubit.selectedBranch == null,
                        onSelectAll: () => cubit.onSelectBranch(null),
                      ),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                                 Search Bar                                 */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: TextField(
                      onChanged: cubit.onTextSearch,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Ionicons.search_outline),
                        labelText: AppStrings.search.tr(),
                        hintText: AppStrings.searchHere.tr(),
                        suffixIcon: IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              useSafeArea: true,
                              isDismissible: true,
                              barrierColor: ColorManager.primary,
                              builder: (context) => FiltersView(
                                onSelectOrderStatus: cubit.changeOrderStatus,
                                onSelectPaymentStatus:
                                    cubit.changePaymentStatus,
                                orderStatus: cubit.paginationObject.orderStatus,
                                paymentStatus:
                                    cubit.paginationObject.paymentStatus,
                              ),
                            ).whenComplete(
                              () => cubit.onRefresh(),
                            );
                          },
                          icon: SvgPicture.asset(
                            SvgAssets.filter,
                            height: AppSize.s25,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),

                /* -------------------------------------------------------------------------- */
                /*                            Reservations Builder                            */
                /* -------------------------------------------------------------------------- */
                 if (!cubit.loadingReservations && cubit.availableReservations.isEmpty)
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
                          AppStrings.noOrders.tr(),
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
                        childAspectRatio: 4.7.spMax,
                      ),
                      itemCount: cubit.loadingReservations
                          ? cubit.availableReservations.length + 4
                          : cubit.availableReservations.length,
                      itemBuilder: (context, index) {
                        if (index > cubit.availableReservations.length - 1) {
                          return ShimmerHelpers.listTileLoading();
                        }
                        if (!cubit.loadingReservations &&
                            index == cubit.availableReservations.length - 2) {
                          cubit.getReservations();
                        }

                        /* ------------------------------ View Builder ------------------------------ */
                        return ReservationOrderListTime(
                          reservation: cubit.availableReservations[index],
                          onTap: () => context
                              .push(
                                Routes.orderDetails,
                                extra: cubit.availableReservations[index],
                              )
                              .whenComplete(() async => cubit.refreshView()),
                        );
                      }),
                ),
                SliverSafeArea(
                    sliver: SliverToBoxAdapter(child: AppSize.s10.height)),
              ],
            ),
          ),
        );
      },
    );
  }
}
