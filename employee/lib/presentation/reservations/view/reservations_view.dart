import 'dart:math';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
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
import '../../analysis/view/analysis_view.dart';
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
  const ReservationsView({super.key, this.startDate, this.endDate});
  final DateTime? startDate;
  final DateTime? endDate;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationsCubit(
        startDate,
        endDate,
        instance(),
        instance(),
        instance(),
      )
        // ..getBranches()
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
          // appBar:
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async {
              cubit.onRefresh();
            },
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.reservations.tr()),
                    actions: [
                      /* -------------------------------------------------------------------------- */
                      /*                             Add New Reservation                            */
                      /* -------------------------------------------------------------------------- */
                      TextButton.icon(
                        onPressed: () => context.push(
                          Routes.addReservation,
                          extra: [
                            null,
                            (_) {},
                            cubit.currentDate,
                          ],
                        ),
                        label: Text(AppStrings.addReservation.tr()),
                        icon: const Icon(CupertinoIcons.plus),
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                // /* -------------------------------------------------------------------------- */
                // /*                               Branch Selector                              */
                // /* -------------------------------------------------------------------------- */

                // SliverToBoxAdapter(
                //   child: ConditionalBuilder(
                //     condition: cubit.loadingBranches,
                //     builder: (context) => Padding(
                //       padding: const EdgeInsets.symmetric(
                //         vertical: AppPadding.p15,
                //         horizontal: AppPadding.p15,
                //       ),
                //       child: ShimmerHelpers.getFieldShimmer(
                //           borderRadius: AppSize.s40),
                //     ),
                //     fallback: (context) => SingleChildScrollView(
                //       padding: const EdgeInsets.symmetric(
                //         vertical: AppPadding.p15,
                //         horizontal: AppPadding.p15,
                //       ),
                //       scrollDirection: Axis.horizontal,
                //       child: ItemsSlidingSelector<Branch>(
                //         children: cubit.availableBranches,
                //         selected: cubit.selectedBranch,
                //         onChange: cubit.onSelectBranch,
                //         textBuilder: (b) => b.name,
                //         selectAll: cubit.selectedBranch == null,
                //         onSelectAll: () => cubit.onSelectBranch(null),
                //       ),
                //     ),
                //   ),
                // ),
                /* -------------------------------------------------------------------------- */
                /*                                 Date Filter                                */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: ConditionalBuilder(
                      condition: Constants.role == UserRole.ARTIST ||
                          cubit.startDate != null &&
                              cubit.startDate == cubit.endDate,
                      builder: (context) => EasyDateTimeLine(
                        initialDate: cubit.currentDate,
                        onDateChange: cubit.updateDate,
                        activeColor: ColorManager.primary,
                        dayProps: EasyDayProps(
                          activeDayStyle: DayStyle(
                            dayNumStyle: const EasyDayProps()
                                .activeDayStyle
                                .dayNumStyle
                                ?.copyWith(
                                  color: ColorManager.white,
                                ),
                          ),
                        ),
                        locale: context.locale.languageCode,
                      ),
                      fallback: (context) => ConstrainedBox(
                        constraints: BoxConstraints(
                            maxWidth: AppConstants.maxScreenWidth.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: DateButtonPicker(
                                title: AppStrings.from.tr(),
                                current: cubit.fromDate,
                                onChange: cubit.updateStartDate,
                              ),
                            ),
                            AppSize.s20.width,
                            Expanded(
                              child: DateButtonPicker(
                                title: AppStrings.to.tr(),
                                current: cubit.toDate,
                                onChange: cubit.updateEndDate,
                              ),
                            ),
                          ],
                        ),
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

                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                        crossAxisSpacing: AppSize.s10,
                        mainAxisSpacing: AppSize.s10,
                        childAspectRatio: 5.spMax,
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
                          onTap: () => context.push(
                            Routes.orderDetails,
                            extra: cubit.availableReservations[index],
                          ),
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
