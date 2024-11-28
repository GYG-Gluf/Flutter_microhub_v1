import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/comment_row_builder.dart';
import '../../../common/widgets/reservation_item_builder.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../filters/filters_view.dart';
import '../../../orders/order_details/widgets/past_comments_builder.dart';
import '../../../reservations/reservation_details/widgets/reservation_service_builder.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/routes_manager.dart';
import '../cubit/cutomer_details_cubit.dart';
import '../cubit/cutomer_details_states.dart';

class CustomerDetailsView extends StatelessWidget {
  const CustomerDetailsView({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerDetailsCubit(
        customer,
        instance(),
        instance(),
      )
        ..getReservations()
        ..getComments(),
      child: const _CustomerDetailsViewBuilder(),
    );
  }
}

class _CustomerDetailsViewBuilder extends StatelessWidget {
  const _CustomerDetailsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerDetailsCubit, CustomerDetailsStates>(
      builder: (context, state) {
        final cubit = CustomerDetailsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit
              ..getReservations(force: true)
              ..getComments(),
            child: CustomScrollView(
              slivers: [
                /* -------------------------------------------------------------------------- */
                /*                                   App Bar                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.customers.tr()),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                              Employee Details                              */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: _CustomerDetailsBuilder(customer: cubit.customer),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),

                /* -------------------------------------------------------------------------- */
                /*                                LAst Commentt                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverToBoxAdapter(
                    child: PastCustomerComments(
                      isLoading: cubit.loadingComments,
                      comments: cubit.availableComments,
                      onSeeAll: () => context.push(
                        Routes.customerComments,
                        extra: cubit.customer,
                      ),
                    ),
                  ),
                ),
                // SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                               Rootosh Builder                              */
                /* -------------------------------------------------------------------------- */
                if (cubit.customer.lastRootoshes.isNotEmpty)
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.rootoshList.tr(),
                            style: context.textTheme.titleLarge,
                          ),
                          AppSize.s15.height,
                          for (var rotoosh in cubit.customer.lastRootoshes)
                            ServiceRootoshBuilder(rootosh: rotoosh),
                          AppSize.s30.height
                        ],
                      ),
                    ),
                  ),

                /* -------------------------------------------------------------------------- */
                /*                                Reservations                                */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding: const EdgeInsets.all(8.0),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.reservations.tr(),
                      style: context.textTheme.titleLarge,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s15.height),

                /* -------------------------------------------------------------------------- */
                /*                                 Search Bar                                 */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: TextField(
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
                              () => cubit.getReservations(),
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

                      return ReservationOrderListTime(
                        reservation: cubit.availableReservations[index],
                        onTap: () {
                          context
                              .push(
                                Routes.orderDetails,
                                extra: cubit.availableReservations[index],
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


class _CustomerDetailsBuilder extends StatelessWidget {
  const _CustomerDetailsBuilder({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //      ╭─                                                        ─╮
        //      │                          Orders                          │
        //      ╰─                                                        ─╯
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: _getDetailBuilder(
              context,
              right: false,
              value: customer.orderCount.toString(),
              name: AppStrings.orders.tr(),
              svg: SvgAssets.filter,
            ),
          ),
        ),
        AppSize.s20.width,
        /* -------------------------------------------------------------------------- */
        /*                                   Details                                  */
        /* -------------------------------------------------------------------------- */
        Expanded(
          flex: 2,
          child: Column(
            children: [
              // /* -------------------------------------------------------------------------- */
              // /*                                Image Builder                               */
              // /* -------------------------------------------------------------------------- */
              // CircleAvatar(
              //   radius: AppSize.s50,
              //   backgroundImage: CachedNetworkImageProvider(
              //     customer.,
              //   ),
              // ),
              // AppSize.s15.height,
              /* -------------------------------------------------------------------------- */
              /*                                Name Builder                                */
              /* -------------------------------------------------------------------------- */
              Text(
                customerName,
                textAlign: TextAlign.center,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeightManager.medium,
                ),
              ),
              AppSize.s7.height,
              /* -------------------------------------------------------------------------- */
              /*                                  Position                                  */
              /* -------------------------------------------------------------------------- */
              Text(
                "${customer.countryCode} ${customer.phoneNumber}",
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium,
              ),
            ],
          ),
        ),
        AppSize.s20.width,

        //      ╭─                                                        ─╮
        //      │                        Birth Date                        │
        //      ╰─                                                        ─╯
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: _getDetailBuilder(
              context,
              right: true,
              value:
                  customer.dateOfBirth.year != 1 ? dateOfBirth : "-- : -- : --",
              name: AppStrings.birthdate.tr(),
              svg: SvgAssets.calendarCheck,
            ),
          ),
        ),
      ],
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Getters                                  */
  /* -------------------------------------------------------------------------- */
  String get dateOfBirth => customer.dateOfBirth.localFormat;
  String get customerName =>
      customer.name.isEmpty ? customer.fullName : customer.name;

  Widget _getDetailBuilder(
    BuildContext context, {
    required String name,
    required String svg,
    required String value,
    required bool right,
  }) =>
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium
                ?.copyWith(fontSize: FontSize.s17.sp),
          ),

          AppSize.s5.height,
          Text(
            name,
            style: context.textTheme.labelMedium,
            textAlign: TextAlign.center,
          ),
          AppSize.s5.height,
          SvgPicture.asset(
            svg,
            height: AppSize.s30,
          ),
          // AppSize.s5.height,
        ],
      );
}
