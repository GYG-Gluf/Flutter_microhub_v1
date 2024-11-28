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
import '../cubit/cutomer_comments_cubit.dart';
import '../cubit/cutomer_comments_states.dart';

class CustomerCommentsView extends StatelessWidget {
  const CustomerCommentsView({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerCommentsCubit(
        customer,
        instance(),
        instance(),
      )..getComments(),
      child: const _CustomerCommentsViewBuilder(),
    );
  }
}

class _CustomerCommentsViewBuilder extends StatelessWidget {
  const _CustomerCommentsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerCommentsCubit, CustomerCommentsStates>(
      builder: (context, state) {
        final cubit = CustomerCommentsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit..getComments(),
            child: CustomScrollView(
              slivers: [
                /* -------------------------------------------------------------------------- */
                /*                                   App Bar                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(cubit.customer.fullName),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                              Employee Details                              */
                /* -------------------------------------------------------------------------- */
                /* -------------------------------------------------------------------------- */
                /*                                LAst Commentt                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s20,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: cubit.loadingComments
                        ? cubit.availableComments.length + 4
                        : cubit.availableComments.length,
                    itemBuilder: (context, index) {
                      if (cubit.loadingComments) {
                        return ShimmerHelpers.getBoxShimmer(
                            height: 0, width: 0);
                      }
                      return CommentItemBuilder(
                        comment: cubit.availableComments[index],
                        isFirstTime: false,
                        loadingReview: false,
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

class _CustomerCommentsBuilder extends StatelessWidget {
  const _CustomerCommentsBuilder({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /* -------------------------------------------------------------------------- */
        /*                                Working Hours                               */
        /* -------------------------------------------------------------------------- */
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

        /* -------------------------------------------------------------------------- */
        /*                                 Branch Name                                */
        /* -------------------------------------------------------------------------- */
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
