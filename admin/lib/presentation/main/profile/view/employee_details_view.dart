import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../analysis/view/analysis_view.dart';
import '../../../common/widgets/chart_builder.dart';
import '../../../common/widgets/header_report_builder.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../orders/order_details/widgets/image_box.dart';
import '../../../orders/order_details/widgets/rating_bar.dart';
import '../../../resources/color_manager.dart';
import '../cubit/employee_details_cubit.dart';
import '../cubit/employee_details_states.dart';

class MyProfileView extends StatelessWidget {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyProfileCubit(
        instance(),
        instance(),
        instance(),
        instance(),
      )..getProfie(),
      child: const _MyProfileViewBuilder(),
    );
  }
}

class _MyProfileViewBuilder extends StatelessWidget {
  const _MyProfileViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProfileCubit, MyProfileStates>(
      builder: (context, state) {
        final cubit = MyProfileCubit.get(context);
        print('${cubit.reports.length} reports');

        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: cubit.loadingProfile || cubit.employee == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppPadding.p20),
                    child: Column(
                      children: [
                        const SizedBox(height: AppSize.s100),
                        ShimmerHelpers.getProfileShimmer(radius: AppSize.s50),
                        const SizedBox(height: AppSize.s40),
                        ShimmerHelpers.getFieldShimmer(),
                        const SizedBox(height: AppSize.s20),
                        ShimmerHelpers.getFieldShimmer(),
                        const SizedBox(height: AppSize.s20),
                        ShimmerHelpers.getFieldShimmer(),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async => cubit
                    ..getProfie()
                    ..getEmployeeReport(),
                  child: CustomScrollView(
                    slivers: [
                      /* -------------------------------------------------------------------------- */
                      /*                                   App Bar                                  */
                      /* -------------------------------------------------------------------------- */
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
                        sliver: SliverAppBar(
                          title: Text(AppStrings.employee.tr()),
                          actions: [
                            IconButton(
                              onPressed: () => DialogsHelper.showActionConfirm(
                                context,
                                message: AppStrings.logout.tr(),
                                onConfirm: () =>
                                    AppCubit.get(context).onLogout(context),
                              ),
                              icon: SvgPicture.asset(
                                SvgAssets.powerOff,
                                height: AppSize.s35,
                              ),
                            ),

                            // if (Constants.role == UserRole.ADMIN ||
                            //     Constants.role == UserRole.SUPERADMIN ||
                            //     Constants.role == UserRole.BRANCHMANAGER)
                            //   IconButton(
                            //     onPressed: () => showModalBottomSheet(
                            //       context: context,
                            //       isScrollControlled: true,
                            //       useSafeArea: true,
                            //       isDismissible: false,
                            //       barrierColor: ColorManager.primary,
                            //       builder: (context) => UpdateEmployeeView(
                            //         employee: cubit.employee,
                            //         onUpdateEmployee: cubit.updateEmployee,
                            //       ),
                            //     ),
                            //     icon: SvgPicture.asset(SvgAssets.edit),
                            //   ),
                          ],
                        ),
                      ),
                      SliverToBoxAdapter(child: AppSize.s30.height),
                      /* -------------------------------------------------------------------------- */
                      /*                              Employee Details                              */
                      /* -------------------------------------------------------------------------- */
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
                        sliver: SliverToBoxAdapter(
                          child: _MyProfileBuilder(employee: cubit.employee!),
                        ),
                      ),
                      SliverToBoxAdapter(child: AppSize.s30.height),

                      /* -------------------------------------------------------------------------- */
                      /*                                 Date Filter                                */
                      /* -------------------------------------------------------------------------- */
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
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
                      SliverToBoxAdapter(child: AppSize.s30.height),

                      /* -------------------------------------------------------------------------- */
                      /*                                   Nubers                                   */
                      /* -------------------------------------------------------------------------- */
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
                        sliver: SliverToBoxAdapter(
                          child: ExpantionReportBuilder(
                            isLoading: cubit.loadingReports,
                            title: AppStrings.orders.tr(),
                            value: cubit.totalOrders.toString(),
                            showCurrency: false,
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(child: AppSize.s30.height),

                      /* -------------------------------------------------------------------------- */
                      /*                                   Reports                                  */
                      /* -------------------------------------------------------------------------- */
                      SliverToBoxAdapter(
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: AppSize.s10,
                          runSpacing: AppSize.s10,
                          children: List.generate(
                            cubit.reports.length,
                            (index) {
                              /* ----------------------------- Loading Handler ---------------------------- */
                              if (index > cubit.reports.length - 1) {
                                return ShimmerHelpers.getBoxShimmer(
                                  width: AppSize.s1,
                                  height: AppSize.s1,
                                  borderRadius: AppSize.s15,
                                );
                              }
                              /* ----------------------------- Branch Builder ---------------------------- */
                              return AppPieChart(
                                percent: cubit.reports[index].percent,
                                color: cubit.reports[index].color,
                                label: cubit.reports[index].label,
                              );
                            },
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(child: AppSize.s30.height),

                      /* -------------------------------------------------------------------------- */
                      /*                              Personal Details                              */
                      /* -------------------------------------------------------------------------- */
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.personalInfo.tr(),
                                style: context.textTheme.titleLarge,
                              ),
                              AppSize.s15.height,
                              /* ---------------------------------- Name ---------------------------------- */
                              TextFormField(
                                enabled: false,
                                controller: TextEditingController(
                                    text: cubit.employee?.enName),
                                decoration: InputDecoration(
                                  hintText: AppStrings.name.tr(),
                                  labelText: AppStrings.name.tr(),
                                  prefixIcon: const Icon(
                                      Ionicons.person_circle_outline),
                                ),
                              ),
                              /* ------------------------------ Email Address ----------------------------- */
                              TextFormField(
                                enabled: false,
                                controller: TextEditingController(
                                    text: cubit.employee?.email),
                                decoration: InputDecoration(
                                  hintText: AppStrings.email.tr(),
                                  labelText: AppStrings.email.tr(),
                                  prefixIcon: const Icon(Ionicons.mail_outline),
                                ),
                              ),
                              /* ------------------------------ Email Address ----------------------------- */
                              TextFormField(
                                enabled: false,
                                controller: TextEditingController(
                                    text: cubit.employee?.formattedPhone),
                                decoration: InputDecoration(
                                  hintText: AppStrings.phoneNumber.tr(),
                                  labelText: AppStrings.phoneNumber.tr(),
                                  prefixIcon: const Icon(
                                      Ionicons.phone_portrait_outline),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // SliverToBoxAdapter(
                      //   child: PastCustomerComments(
                      //     isLoading: cubit.loadingReviews,
                      //     comments: cubit.reviews,
                      //   ),
                      // ),

                      /* -------------------------------------------------------------------------- */
                      /*                               Reviews Builder                              */
                      /* -------------------------------------------------------------------------- */
                      if (Constants.role == UserRole.ARTIST)
                        SliverPadding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p15),
                            sliver: SliverToBoxAdapter(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppSize.s20.height,
                                  Text(
                                    AppStrings.reviewed.tr(),
                                    style: context.textTheme.headlineSmall,
                                  ),
                                  AppSize.s20.height,
                                ],
                              ),
                            )),
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p15),
                        sliver: SliverGrid.builder(
                          gridDelegate:
                              SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                            crossAxisSpacing: AppSize.s10,
                            mainAxisSpacing: AppSize.s20,
                            childAspectRatio: 1.spMax,
                          ),
                          itemCount: cubit.loadingReviews
                              ? cubit.reviews.length + 2
                              : cubit.reviews.length,
                          itemBuilder: (context, index) {
                            if (index > cubit.reviews.length - 1) {
                              return ShimmerHelpers.getBoxShimmer(
                                  height: 0, width: 0);
                            }

                            if (index == cubit.reviews.length - 1 &&
                                !cubit.loadingReviews) {
                              cubit.getReviews();
                            }
                            return ArtistCommentBuilder(
                              comment: cubit.reviews[index],
                              isFirstTime: false,
                              loadingReview: false,
                            );
                          },
                        ),
                      ),

                      SliverSafeArea(
                        sliver: SliverToBoxAdapter(child: AppSize.s30.height),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _MyProfileBuilder extends StatelessWidget {
  const _MyProfileBuilder({super.key, required this.employee});
  final Employee employee;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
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
                  value: employee.workingHours,
                  name: AppStrings.workingHours.tr(),
                  svg: SvgAssets.alarm,
                ),
              ),
            ),
            AppSize.s20.width,
            /* -------------------------------------------------------------------------- */
            /*                                   Details                                  */
            /* -------------------------------------------------------------------------- */
            Expanded(
              // flex: 2,
              child: Column(
                children: [
                  /* -------------------------------------------------------------------------- */
                  /*                                Image Builder                               */
                  /* -------------------------------------------------------------------------- */
                  CircleAvatar(
                    radius: AppSize.s50,
                    backgroundImage: CachedNetworkImageProvider(
                      employee.image,
                    ),
                  ),
                  AppSize.s15.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Name Builder                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    employee.enName,
                    textAlign: TextAlign.center,
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                  AppSize.s7.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                  Position                                  */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    positionName.orEmpty(),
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
                  value: branchName.orEmpty(),
                  name: AppStrings.branchName.tr(),
                  svg: SvgAssets.locationPin,
                ),
              ),
            ),
          ],
        ),
        if (Constants.role == UserRole.ARTIST) ...[
          const HorizontalSeperator(),
          Row(
            children: [
              /* -------------------------------------------------------------------------- */
              /*                                Working Hours                               */
              /* -------------------------------------------------------------------------- */
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _getDetailBuilder(
                    context,
                    right: true,
                    value: employee.oldestAvgRating.toStringAsFixed(0),
                    name: AppStrings.oldestRatting.tr(),
                    svg: null,
                  ),
                ),
              ),
              AppSize.s50.width,
              /* -------------------------------------------------------------------------- */
              /*                                   Details                                  */
              /* -------------------------------------------------------------------------- */
              Expanded(
                // flex: 2,
                child: Center(
                  child: FittedBox(
                    child: Column(
                      children: [
                        _RatingBarBuilder(
                          rating: employee.totalReviews,
                          ignoreGestures: true,
                          onChange: (_) {},
                        ),
                        AppSize.s10.height,
                        SvgPicture.asset(
                          SvgAssets.success,
                          height: AppSize.s60,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AppSize.s50.width,

              /* -------------------------------------------------------------------------- */
              /*                                 Branch Name                                */
              /* -------------------------------------------------------------------------- */
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _getDetailBuilder(
                    context,
                    right: true,
                    value: employee.newestAvgRating.toStringAsFixed(0),
                    name: AppStrings.newestRatting.tr(),
                    svg: null,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Getters                                  */
  /* -------------------------------------------------------------------------- */
  String? get positionName => AppConstants.isArabic
      ? employee.position?.positionInArabic
      : employee.position?.positionInEnglish;
  String? get branchName => employee.branch?.name;
  // String? get workingHoures => employee.;

  Widget _getDetailBuilder(
    BuildContext context, {
    required String name,
    required String? svg,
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
          if (svg != null) ...[
            AppSize.s5.height,
            SvgPicture.asset(
              svg,
              height: AppSize.s30,
            ),
          ],
          // AppSize.s5.height,
        ],
      );
}

class _RatingBarBuilder extends StatelessWidget {
  const _RatingBarBuilder(
      {super.key,
      required this.rating,
      this.ignoreGestures = false,
      required this.onChange});
  final double rating;
  final Function(double) onChange;
  final bool ignoreGestures;
  @override
  Widget build(BuildContext context) {
    return RatingBar(
      initialRating: rating,
      direction: Axis.horizontal,
      allowHalfRating: false,
      ignoreGestures: ignoreGestures,
      onRatingUpdate: onChange,
      itemCount: 5,
      itemSize: AppSize.s30,
      ratingWidget: RatingWidget(
        full: const Icon(
          Icons.star_rate_rounded,
          color: ColorManager.primary,
        ),
        half: const Icon(
          Icons.star_half_rounded,
          color: ColorManager.primary,
        ),
        empty: const Icon(
          Icons.star_rate_rounded,
          color: ColorManager.grey2,
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                           Comment History Builder                          */
/* -------------------------------------------------------------------------- */

class ArtistCommentBuilder extends StatelessWidget {
  const ArtistCommentBuilder({
    super.key,
    required this.comment,
    required this.isFirstTime,
    required this.loadingReview,
    this.onRating,
  });
  final OrderComment comment;
  final bool isFirstTime;
  final bool loadingReview;
  final Function(BuildContext, double, double, String, String)? onRating;

  Review? getReviewBefore() {
    for (var item in comment.reviews) {
      if (item.imageOrder == "before") {
        return item;
      }
    }
    return null;
  }

  Review? getReviewAfter() {
    for (var item in comment.reviews) {
      if (item.imageOrder == "after") {
        return item;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p10,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSize.s10.height,
          Text(
            comment.content,
            style: context.textTheme.titleMedium,
          ),
          AppSize.s10.height,
          /* -------------------------------------------------------------------------- */
          /*                                   Before                                   */
          /* -------------------------------------------------------------------------- */

          if (comment.imageBeforeUrl.isNotEmpty) ...[
            Text(
              AppStrings.imageBefore.tr(),
              style: context.textTheme.labelMedium,
            ),
            AppSize.s5.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommentImageBoxBuilder(url: comment.imageBeforeUrl),
                if (getReviewBefore() != null || loadingReview) ...[
                  AppSize.s20.width,
                  Expanded(
                    child: ConditionalBuilder(
                      condition: loadingReview,
                      builder: (context) =>
                          ShimmerHelpers.getTextShimmer(width: AppSize.s150),
                      fallback: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getReviewBefore()!.commentBefore,
                            style: context.textTheme.titleSmall,
                          ),
                          CommentRatingBarBuilder(
                            ignoreGestures: true,
                            rating: getReviewBefore()!.rating.toDouble(),
                            onChange: (_) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
            AppSize.s10.height
          ],
          /* -------------------------------------------------------------------------- */
          /*                                    After                                   */
          /* -------------------------------------------------------------------------- */
          if (comment.imageAfterUrl.isNotEmpty) ...[
            Text(
              AppStrings.imageAfter.tr(),
              style: context.textTheme.labelMedium,
            ),
            AppSize.s5.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommentImageBoxBuilder(url: comment.imageAfterUrl),
                if (getReviewAfter() != null || loadingReview) ...[
                  AppSize.s20.width,
                  Expanded(
                    child: ConditionalBuilder(
                      condition: loadingReview,
                      builder: (context) =>
                          ShimmerHelpers.getTextShimmer(width: AppSize.s150),
                      fallback: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getReviewAfter()!.commenAfter,
                            style: context.textTheme.titleSmall,
                          ),
                          CommentRatingBarBuilder(
                            ignoreGestures: true,
                            rating: getReviewAfter()!.rating.toDouble(),
                            onChange: (_) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
            AppSize.s10.height
          ],

          /* -------------------------------------------------------------------------- */
          /*                                 Reviewd By                                 */
          /* -------------------------------------------------------------------------- */
          if (getReviewAfter() != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.reviewed.tr(),
                  style: context.textTheme.labelMedium,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(
                      (comment.reviews.first.viewer?.image).orEmpty(),
                    ),
                  ),
                  title: Text(
                    (comment.reviews.first.viewer?.username).orEmpty(),
                  ),
                  subtitle: Text(
                    (comment.reviews.first.viewer?.role.name).orEmpty(),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
