import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../analysis/view/analysis_view.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../common/widgets/shimmers.dart';
import '../../filters/filters_view.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/orders_states.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key, this.branch, this.startDate, this.endDate});
  final String? branch;
  final DateTime? startDate;
  final DateTime? endDate;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(
        instance(),
        instance(),
        instance(),
        branch,
        startDate,
        endDate,
      )..getOrders(),
      child: const _OrdersViewBuilder(),
    );
  }
}

class _OrdersViewBuilder extends StatelessWidget {
  const _OrdersViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersStates>(
      builder: (context, state) {
        final cubit = OrdersCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */
          appBar: AppBar(
            title: Text(Constants.role == UserRole.ACCOUNTANT
                ? AppStrings.refundedOrders.tr()
                : Constants.role == UserRole.COORDINATOR
                    ? AppStrings.absentOrders.tr()
                    : AppStrings.orders.tr()),
            actions: [
              if (Constants.role != UserRole.ACCOUNTANT)
                TextButton.icon(
                  onPressed: () => context.push(
                    Routes.addReservation,
                    extra: [
                      null,
                      (_) {},
                      cubit.newReservationDate,
                    ],
                  ),
                  label: Text(AppStrings.addReservation.tr()),
                  icon: const Icon(CupertinoIcons.plus),
                ),
            ],
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit.onRefresh(),
            child: CustomScrollView(
              slivers: [
                // /* -------------------------------------------------------------------------- */
                // /*                                  Calendar                                  */
                // /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                //   sliver: SliverToBoxAdapter(
                //     child: EasyDateTimeLine(
                //       initialDate: cubit.currentDate,
                //       onDateChange: cubit.updateDate,
                //       activeColor: ColorManager.primary,
                //       dayProps: EasyDayProps(
                //         activeDayStyle: DayStyle(
                //           dayNumStyle: const EasyDayProps()
                //               .activeDayStyle
                //               .dayNumStyle
                //               ?.copyWith(
                //                 color: ColorManager.white,
                //               ),
                //         ),
                //       ),
                //       locale: context.locale.languageCode,
                //     ),
                //   ),
                // ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                /* -------------------------------------------------------------------------- */
                /*                                 Date Filter                                */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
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
                        suffixIcon: Constants.role == UserRole.COORDINATOR
                            ? null
                            : IconButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    useSafeArea: true,
                                    isDismissible: true,
                                    barrierColor: ColorManager.primary,
                                    builder: (context) => FiltersView(
                                      onSelectOrderStatus:
                                          cubit.changeOrderStatus,
                                      onSelectPaymentStatus:
                                          cubit.changePaymentStatus,
                                      orderStatus:
                                          cubit.paginationObject.orderStatus,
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
                /*                            Orders Builder                            */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s20,
                      childAspectRatio: 5.spMax,
                    ),
                    itemCount: cubit.loadingOrders
                        ? cubit.availableOrders.length + 4
                        : cubit.availableOrders.length,
                    itemBuilder: (context, index) {
                      if (index > cubit.availableOrders.length - 1) {
                        return ShimmerHelpers.listTileLoading();
                      }

                      if (!cubit.loadingOrders &&
                          index == cubit.availableOrders.length - 2 &&
                          Constants.role != UserRole.ACCOUNTANT) {
                        cubit.getOrders();
                      }

                      return ReservationOrderListTime(
                        reservation: cubit.availableOrders[index],
                        onTap: () {
                          context
                              .push(
                                Routes.orderDetails,
                                extra: cubit.availableOrders[index],
                              )
                              .then((_) => cubit.onPopOrderDetails());
                        },
                      );
                    },
                  ),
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
