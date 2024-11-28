import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/items_sliding_selector.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../orders/add_order_comment/view/add_comment_view.dart';
import '../cubit/reservation_details_cubit.dart';
import '../cubit/reservation_details_states.dart';
import '../widgets/reservation_service_builder.dart';

class ReservationDetailsView extends StatelessWidget {
  const ReservationDetailsView({super.key, required this.reservation});
  final Reservation reservation;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationDetailsCubit(reservation),
      child: const _ReservationDetailsViewBuilder(),
    );
  }
}

class _ReservationDetailsViewBuilder extends StatelessWidget {
  const _ReservationDetailsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationDetailsCubit, ReservationDetailsStates>(
      builder: (context, state) {
        final cubit = ReservationDetailsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */
          appBar: AppBar(
            leadingWidth: AppSize.s70,
            leading: Padding(
              padding: EdgeInsets.only(
                right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
              ),
              child: const BackButton(),
            ),
            title: Text(AppStrings.order.tr()),
            actions: [],
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: AppSize.s30.height),
              /* -------------------------------------------------------------------------- */
              /*                               Client Details                               */
              /* -------------------------------------------------------------------------- */

              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /* ------------------------------- Client Name ------------------------------ */
                    Text(
                      (cubit.reservation.customer?.fullName).orEmpty(),
                      style: context.textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeightManager.medium,
                      ),
                    ),
                    AppSize.s5.height,
                    /* ------------------------------ Phone Number ------------------------------ */
                    Row(
                      children: [
                        const Icon(
                          Ionicons.call_outline,
                          size: AppSize.s16,
                        ),
                        AppSize.s5.width,
                        Text(
                          "${(cubit.reservation.customer?.countryCode).orEmpty()} ${(cubit.reservation.customer?.phoneNumber).orEmpty()}",
                          style: context.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const HorizontalSeperator(margin: AppSize.s30),
                  ],
                ),
              ),
              /* -------------------------------------------------------------------------- */
              /*                                Order Details                               */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    /* --------------------------------- Branch --------------------------------- */
                    _OrderDetailRow(
                      svg: SvgAssets.locationPin,
                      titel: AppStrings.branchName.tr(),
                      value: (cubit.reservation.branch?.name).orEmpty(),
                    ),
                    const HorizontalSeperator(margin: AppSize.s20),

                    /* ---------------------------------- Date ---------------------------------- */
                    _OrderDetailRow(
                      svg: SvgAssets.calendarCheck,
                      titel: AppStrings.startDate.tr(),
                      value:
                          IntlFormatter.dateFormat(cubit.reservation.startTime),
                    ),
                    const HorizontalSeperator(margin: AppSize.s20),

                    /* ---------------------------------- time ---------------------------------- */
                    _OrderDetailRow(
                      svg: SvgAssets.alarm,
                      titel: AppStrings.startTime.tr(),
                      value:
                          "${IntlFormatter.timeFormat(cubit.reservation.startTime)} - ${IntlFormatter.timeFormat(cubit.reservation.endTime)}",
                    ),
                    const HorizontalSeperator(margin: AppSize.s40),
                  ],
                ),
              ),
              /* -------------------------------------------------------------------------- */
              /*                              Services Builder                              */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: Text(
                  AppStrings.services.tr(),
                  style: context.textTheme.titleLarge,
                ),
              ),
              SliverToBoxAdapter(child: AppSize.s30.height),
              SliverList.separated(
                itemCount: cubit.reservation.services.length,
                itemBuilder: (context, index) => ReservationServiceBuilder(
                    service: cubit.reservation.services[index]),
                separatorBuilder: (context, index) =>
                    const HorizontalSeperator(),
              ),
              SliverToBoxAdapter(child: AppSize.s30.height),

              /* -------------------------------------------------------------------------- */
              /*                                 Add Comment                                */
              /* -------------------------------------------------------------------------- */
              // SliverToBoxAdapter(
              //   child: AppButton(
              //     text: AppStrings.addCommnet.tr(),
              //     onPressed: () =>
              //         showModalBottomSheet(
              //                   context: context,
              //                   isScrollControlled: true,
              //                   useSafeArea: true,
              //                   isDismissible: false,
              //                   barrierColor: ColorManager.primary,
              //                   builder: (context) => OrderCommentView(
              //                     order: cubit.reservation.id,
              //                     onOrderComment: (_) {},
              //                   ),
              //                 ),
              //   ),
              // ),
              SliverSafeArea(
                sliver: SliverToBoxAdapter(child: AppSize.s30.height),
              ),
            ]
                .map(
                  (sliver) => SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                    sliver: sliver,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class _OrderDetailRow extends StatelessWidget {
  const _OrderDetailRow(
      {super.key, required this.svg, required this.titel, required this.value});
  final String svg;
  final String titel;
  final String value;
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
                titel,
                style: context.textTheme.labelMedium,
              ),
              AppSize.s5.height,
              Text(
                value,
                style: context.textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// class _ReservationDetailsViewBuilder extends StatelessWidget {
//   const _ReservationDetailsViewBuilder({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ReservationDetailsCubit, ReservationDetailsStates>(
//       builder: (context, state) {
//         final cubit = ReservationDetailsCubit.get(context);
//         return Scaffold(
//           /* -------------------------------------------------------------------------- */
//           /*                                   App Bar                                  */
//           /* -------------------------------------------------------------------------- */
//           appBar: AppBar(
//             leadingWidth: AppSize.s70,
//             leading: Padding(
//               padding: EdgeInsets.only(
//                 right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
//                 left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
//               ),
//               child: const BackButton(),
//             ),
//             title: Text(AppStrings.order.tr()),
//             actions: [
//               IconButton(
//                 onPressed: () => context.push(
//                   Routes.editOrder,
//                   extra: [
//                     cubit.order,
//                     cubit.onUpdateOrder,
//                   ],
//                 ),
//                 icon: SvgPicture.asset(SvgAssets.edit),
//               ),
//               AppSize.s20.width,
//             ],
//           ),
//           /* -------------------------------------------------------------------------- */
//           /*                                    Body                                    */
//           /* -------------------------------------------------------------------------- */
//           body: CustomScrollView(
//             slivers: [
//               SliverToBoxAdapter(child: AppSize.s30.height),
//               /* -------------------------------------------------------------------------- */
//               /*                               Client Details                               */
//               /* -------------------------------------------------------------------------- */

//               SliverPadding(
//                 padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
//                 sliver: SliverToBoxAdapter(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /* ------------------------------- Client Name ------------------------------ */
//                       Text(
//                         (cubit.reservation.customer?.fullName).orEmpty(),
//                         style: context.textTheme.headlineLarge?.copyWith(
//                           fontWeight: FontWeightManager.medium,
//                         ),
//                       ),
//                       AppSize.s10.height,
//                       /* ------------------------------- Client Name ------------------------------ */
//                       Text(
//                         "${(cubit.reservation.customer?.countryCode).orEmpty()} ${(cubit.reservation.customer?.phoneNumber).orEmpty()}",
//                         style: context.textTheme.labelMedium,
//                       ),
//                       const HorizontalSeperator(margin: AppSize.s30),
//                     ],
//                   ),
//                 ),
//               ),
//               /* -------------------------------------------------------------------------- */
//               /*                                Order Details                               */
//               /* -------------------------------------------------------------------------- */
//               SliverPadding(
//                 padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
//                 sliver: SliverToBoxAdapter(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       /* --------------------------------- Branch --------------------------------- */
//                       _OrderDetailRow(
//                         svg: SvgAssets.locationPin,
//                         titel: AppStrings.branchName.tr(),
//                         value: (cubit.reservation.branch?.name).orEmpty(),
//                       ),
//                       const HorizontalSeperator(margin: AppSize.s20),

//                       /* ---------------------------------- Date ---------------------------------- */

//                       _OrderDetailRow(
//                         svg: SvgAssets.calendarCheck,
//                         titel: AppStrings.startDate.tr(),
//                         value: IntlFormatter.dateTimeFormat(
//                           cubit.reservation.startTime.toLocal(),
//                         ),
//                       ),
//                       const HorizontalSeperator(margin: AppSize.s20),
//                       _OrderDetailRow(
//                         svg: SvgAssets.calendarCheck,
//                         titel: AppStrings.endTime.tr(),
//                         value: IntlFormatter.dateTimeFormat(
//                           cubit.reservation.endTime.toLocal(),
//                         ),
//                       ),
//                       const HorizontalSeperator(margin: AppSize.s20),

//                       // /* ---------------------------------- time ---------------------------------- */
//                       // _OrderDetailRow(
//                       //   svg: SvgAssets.alarm,
//                       //   titel: AppStrings.startTime.tr(),
//                       //   value:
//                       //       "${IntlFormatter.timeFormat(cubit.order.startTime)} - ${IntlFormatter.timeFormat(cubit.order.endTime)}",
//                       // ),
//                       // const HorizontalSeperator(margin: AppSize.s40),
//                     ],
//                   ),
//                 ),
//               ),

//               // /* -------------------------------------------------------------------------- */
//               // /*                               Slider Builder                               */
//               // /* -------------------------------------------------------------------------- */
//               // SliverToBoxAdapter(
//               //   child: SingleChildScrollView(
//               //     padding: const EdgeInsets.symmetric(
//               //       vertical: AppPadding.p15,
//               //       horizontal: AppPadding.p15,
//               //     ),
//               //     scrollDirection: Axis.horizontal,
//               //     child: ItemsSlidingSelector<String>(
//               //       selected: cubit.selectedSlider,
//               //       onChange: cubit.changeSliderSelection,
//               //       children: const [
//               //         AppStrings.services,
//               //         AppStrings.artist,
//               //         AppStrings.comment,
//               //         AppStrings.receipt,
//               //       ],
//               //       textBuilder: (b) => b.tr(),
//               //     ),
//               //   ),
//               // ),
//               // /* -------------------------------------------------------------------------- */
//               // /*                                Item Selector                               */
//               // /* -------------------------------------------------------------------------- */
//               // SliverPadding(
//               //   padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
//               //   sliver: SliverToBoxAdapter(
//               //     child: ExpandablePageView(
//               //       controller: cubit.sliderController,
//               //       children: [
//               //         /* -------------------------------------------------------------------------- */
//               //         /*                                  Services                                  */
//               //         /* -------------------------------------------------------------------------- */
//               //         _ServicesBuilder(
//               //           services: cubit.reservation.services ?? [],
//               //         ),
//               //         /* -------------------------------------------------------------------------- */
//               //         /*                                   Artist                                   */
//               //         /* -------------------------------------------------------------------------- */
//               //         _ArtistBuilder(artist: cubit.reservation.),
//               //         /* -------------------------------------------------------------------------- */
//               //         /*                                   Comment                                  */
//               //         /* -------------------------------------------------------------------------- */
//               //         _CommentViewBuilder(
//               //           orderId: cubit.order.id,
//               //           loading: cubit.isLoadingComment,
//               //           error: cubit.isCommentError,
//               //           isArtist: cubit.isArtist,
//               //           comment: cubit.comment,
//               //           onRating: cubit.submitRating,
//               //           onOrderComment: cubit.setOrderComment,
//               //           onRefresh: cubit.getOrderComment,
//               //         ),
//               //         /* -------------------------------------------------------------------------- */
//               //         /*                               Receipt Builder                              */
//               //         /* -------------------------------------------------------------------------- */
//               //         Container(
//               //           child: ListTile(
//               //             onTap: () => cubit.createReceipt(context),
//               //             shape: const RoundedRectangleBorder(),
//               //             contentPadding: const EdgeInsets.symmetric(
//               //                 horizontal: AppPadding.p20),
//               //             leading: const CircleAvatar(
//               //               radius: AppSize.s25,
//               //               backgroundColor: ColorManager.transparent,
//               //               backgroundImage: AssetImage(ImageAssets.success),
//               //             ),
//               //             /* ---------------------------------- Title --------------------------------- */
//               //             title: Text(AppStrings.receipt.tr()),
//               //             /* ------------------------------- Sub- Title ------------------------------- */
//               //             subtitle: Text(
//               //                 IntlFormatter.dateTimeFormat(cubit.order.date)),
//               //             /* -------------------------------- Trailing -------------------------------- */
//               //             // trailing: Row(
//               //             //   mainAxisSize: MainAxisSize.min,
//               //             //   children: [
//               //             //     SvgPicture.asset(
//               //             //       SvgAssets.locationPin,
//               //             //       height: AppSize.s20,
//               //             //     ),
//               //             //     AppSize.s5.width,
//               //             //     Text(
//               //             //       branch.orEmpty(),
//               //             //       style: context.textTheme.bodyMedium,
//               //             //     ),
//               //             //   ],
//               //             // ),
//               //           ),
//               //         ),
//               //       ],
//               //     ),
//               //   ),
//               // ),

//               // /* -------------------------------------------------------------------------- */
//               // /*                              Services Builder                              */
//               // /* -------------------------------------------------------------------------- */

//               // SliverToBoxAdapter(child: AppSize.s30.height),
//               /* -------------------------------------------------------------------------- */
//               /*                              Assign To Artist                              */
//               /* -------------------------------------------------------------------------- */

//               // if (Constants.role == UserRole.SUPERADMIN ||
//               //     Constants.role == UserRole.ADMIN)
//               //   SliverToBoxAdapter(
//               //     child: AppButton(
//               //       text: AppStrings.assignToArtist.tr(),
//               //       background: ColorManager.backgroundColor.withOpacity(0.5),
//               //       textColor: ColorManager.primary,
//               //       onPressed: () => showModalBottomSheet(
//               //         context: context,
//               //         isScrollControlled: true,
//               //         useSafeArea: true,
//               //         isDismissible: false,
//               //         barrierColor: ColorManager.primary,
//               //         builder: (context) => AssignEmployeesView(
//               //           branchId: null,
//               //           onSelection: (_) {},
//               //         ),
//               //       ),
//               //     ),
//               //   ),

//               /* -------------------------------------------------------------------------- */
//               /*                                   Artist                                   */
//               /* -------------------------------------------------------------------------- */

//               SliverSafeArea(
//                 sliver: SliverToBoxAdapter(child: AppSize.s30.height),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class _ErrorCommentView extends StatelessWidget {
//   const _ErrorCommentView({super.key, required this.onRefresh});
//   final VoidCallback onRefresh;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppPadding.p10,
//         vertical: AppPadding.p20,
//       ),
//       clipBehavior: Clip.antiAlias,
//       decoration: BoxDecoration(
//         color: ColorManager.offWhite,
//         borderRadius: BorderRadius.circular(AppSize.s20),
//       ),
//       child: Column(
//         children: [
//           Center(child: Text(AppStrings.defaultError.tr())),
//           AppSize.s20.height,
//           IconButton(
//             onPressed: onRefresh,
//             icon: const Icon(
//               Icons.refresh,
//               color: ColorManager.primary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /* -------------------------------------------------------------------------- */
// /*                                Slider Items                                */
// /* -------------------------------------------------------------------------- */
// class _ServicesBuilder extends StatelessWidget {
//   const _ServicesBuilder({super.key, required this.services});
//   final List<SystemService> services;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           AppStrings.services.tr(),
//           style: context.textTheme.titleLarge,
//         ),
//         AppSize.s10.height,
//         for (int i = 0; i < services.length; i++)
//           Column(
//             children: [
//               ReservationServiceBuilder(
//                 service: services[i],
//                 showPrice: false,
//               ),
//               if (i != services.length - 1) const HorizontalSeperator()
//             ],
//           ),
//       ],
//     );
//   }
// }

// /* -------------------------------------------------------------------------- */
// /*                               Comment Builder                              */
// /* -------------------------------------------------------------------------- */
// class _CommentViewBuilder extends StatelessWidget {
//   const _CommentViewBuilder(
//       {super.key,
//       required this.orderId,
//       required this.loading,
//       required this.error,
//       required this.isArtist,
//       this.comment,
//       this.onRating,
//       required this.onOrderComment,
//       required this.onRefresh});
//   final String orderId;
//   final bool loading;
//   final bool error;
//   final bool isArtist;
//   final OrderComment? comment;
//   final Function(BuildContext, double, double)? onRating;
//   final Function(OrderComment) onOrderComment;
//   final VoidCallback onRefresh;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           AppStrings.comment.tr(),
//           style: context.textTheme.titleLarge,
//         ),
//         AppSize.s20.height,
//         ConditionalBuilder(
//           condition: loading,
//           builder: (context) => ShimmerHelpers.getFieldShimmer(),
//           fallback: (context) => AnimatedCrossFade(
//             duration: const Duration(milliseconds: 200),
//             crossFadeState:
//                 error ? CrossFadeState.showFirst : CrossFadeState.showSecond,
//             firstChild: _ErrorCommentView(onRefresh: onRefresh),
//             secondChild: ConditionalBuilder(
//               condition: comment == null,
//               fallback: (context) => _CommentItemBuilder(
//                 comment: comment!,
//                 onRating:
//                     Constants.role == UserRole.ARTISTMANAGER ? onRating : null,
//               ),
//               builder: (context) => _EmptyCommentView(
//                 onAdd: !isArtist
//                     ? null
//                     : () => showModalBottomSheet(
//                           context: context,
//                           isScrollControlled: true,
//                           useSafeArea: true,
//                           isDismissible: false,
//                           barrierColor: ColorManager.primary,
//                           builder: (context) => OrderCommentView(
//                             order: orderId,
//                             onOrderComment: onOrderComment,
//                           ),
//                         ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// /* -------------------------------------------------------------------------- */
// /*                               Artist Builder                               */
// /* -------------------------------------------------------------------------- */
// class _ArtistBuilder extends StatelessWidget {
//   const _ArtistBuilder({super.key, this.artist});
//   final Employee? artist;
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           AppStrings.employee.tr(),
//           style: context.textTheme.titleLarge,
//         ),
//         AppSize.s20.height,
//         ConditionalBuilder(
//           condition: (artist?.id).orEmpty().isEmpty,
//           builder: (context) => _EmptyItemMessageBuilder(
//               message: "${AppStrings.no.tr()} ${AppStrings.employee.tr()}"),
//           fallback: (context) => ListTile(
//             onTap: () => context.push(
//               Routes.employee,
//               extra: [
//                 artist!,
//                 (_) {},
//               ],
//             ),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: AppPadding.p10),
//             leading: CircleAvatar(
//               backgroundImage: CachedNetworkImageProvider(
//                 (artist?.image).orEmpty(),
//               ),
//             ),
//             title: Text(
//               (artist?.enName).orEmpty(),
//             ),
//             subtitle: Text(
//               (artist?.role).orEmpty(),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _EmptyCommentView extends StatelessWidget {
//   const _EmptyCommentView({super.key, required this.onAdd});
//   final VoidCallback? onAdd;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppPadding.p10,
//         vertical: AppPadding.p20,
//       ),
//       clipBehavior: Clip.antiAlias,
//       decoration: BoxDecoration(
//         color: ColorManager.offWhite,
//         borderRadius: BorderRadius.circular(AppSize.s20),
//       ),
//       child: Column(
//         children: [
//           Center(child: Text(AppStrings.noComment.tr())),
//           if (onAdd != null) ...[
//             AppSize.s20.height,
//             AppButton(
//               text: AppStrings.addCommnet.tr(),
//               onPressed: onAdd,
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _EmptyItemMessageBuilder extends StatelessWidget {
//   const _EmptyItemMessageBuilder({super.key, required this.message});
//   final String message;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppPadding.p10,
//         vertical: AppPadding.p20,
//       ),
//       clipBehavior: Clip.antiAlias,
//       decoration: BoxDecoration(
//         color: ColorManager.offWhite,
//         borderRadius: BorderRadius.circular(AppSize.s20),
//       ),
//       child: Center(child: Text(message)),
//     );
//   }
// }

// class _CommentItemBuilder extends StatelessWidget {
//   const _CommentItemBuilder({super.key, required this.comment, this.onRating});
//   final OrderComment comment;
//   final Function(BuildContext, double, double)? onRating;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppPadding.p10,
//         vertical: AppPadding.p10,
//       ),
//       clipBehavior: Clip.antiAlias,
//       decoration: BoxDecoration(
//         color: ColorManager.offWhite,
//         borderRadius: BorderRadius.circular(AppSize.s20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           /* -------------------------------------------------------------------------- */
//           /*                              Employee Builder                              */
//           /* -------------------------------------------------------------------------- */
//           ListTile(
//             contentPadding: EdgeInsets.zero,
//             leading: CircleAvatar(
//               backgroundImage: CachedNetworkImageProvider(
//                 (comment.employee?.image).orEmpty(),
//               ),
//             ),
//             title: Text(
//               (comment.employee?.enName).orEmpty(),
//             ),
//             subtitle: Text(
//               (comment.employee?.role).orEmpty(),
//             ),
//             trailing: onRating == null
//                 ? null
//                 : TextButton.icon(
//                     onPressed: () => showModalBottomSheet(
//                       context: context,
//                       builder: (context) => Align(
//                         child: _CommentReviewPicker(
//                           imageBefore: comment.imageBeforeUrl,
//                           imageAfter: comment.imageAfterUrl,
//                           onSubmit: (before, after) =>
//                               onRating?.call(context, before, after),
//                         ),
//                       ),
//                     ),
//                     icon: const Icon(Icons.star_half_rounded),
//                     label: Text(
//                       AppStrings.addReview.tr(),
//                     ),
//                   ),
//           ),
//           /* -------------------------------------------------------------------------- */
//           /*                                   Before                                   */
//           /* -------------------------------------------------------------------------- */
//           Text(
//             AppStrings.imageBefore.tr(),
//             style: context.textTheme.labelMedium,
//           ),
//           AppSize.s5.height,
//           _ImageBoxBuilder(url: comment.imageBeforeUrl),
//           AppSize.s10.height,
//           /* -------------------------------------------------------------------------- */
//           /*                                    After                                   */
//           /* -------------------------------------------------------------------------- */
//           Text(
//             AppStrings.imageAfter.tr(),
//             style: context.textTheme.labelMedium,
//           ),
//           AppSize.s5.height,
//           _ImageBoxBuilder(url: comment.imageAfterUrl),
//         ],
//       ),
//     );
//   }
// }

// class _ImageBoxBuilder extends StatelessWidget {
//   const _ImageBoxBuilder({super.key, required this.url});
//   final String url;
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => showImageViewer(
//         context,
//         CachedNetworkImageProvider(url),
//         doubleTapZoomable: true,
//         swipeDismissible: true,
//         useSafeArea: true,
//       ),
//       child: Container(
//         clipBehavior: Clip.antiAlias,
//         width: AppSize.s100,
//         height: AppSize.s80,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppSize.s20),
//           image: DecorationImage(
//             image: CachedNetworkImageProvider(url),
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _CommentReviewPicker extends StatefulWidget {
//   const _CommentReviewPicker(
//       {super.key,
//       required this.imageBefore,
//       required this.imageAfter,
//       required this.onSubmit});
//   final String imageBefore;
//   final String imageAfter;
//   final Function(double, double) onSubmit;

//   @override
//   State<_CommentReviewPicker> createState() => _CommentReviewPickerState();
// }

// class _CommentReviewPickerState extends State<_CommentReviewPicker> {
//   double beforeRating = 0.0;
//   double afterRating = 0.0;

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(
//             vertical: AppPadding.p20, horizontal: AppPadding.p30),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /* -------------------------------------------------------------------------- */
//             /*                                   Before                                   */
//             /* -------------------------------------------------------------------------- */
//             Text(
//               AppStrings.imageBefore.tr(),
//               style: context.textTheme.labelMedium,
//             ),
//             AppSize.s5.height,
//             Row(
//               children: [
//                 _ImageBoxBuilder(url: widget.imageBefore),
//                 Expanded(
//                   child: Center(
//                     child: _RatingBarBuilder(
//                       rating: beforeRating,
//                       onChange: (value) => setState(() {
//                         beforeRating = value;
//                       }),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//             AppSize.s40.height,
//             /* -------------------------------------------------------------------------- */
//             /*                                    After                                   */
//             /* -------------------------------------------------------------------------- */
//             Text(
//               AppStrings.imageAfter.tr(),
//               style: context.textTheme.labelMedium,
//             ),
//             AppSize.s5.height,
//             Row(
//               children: [
//                 _ImageBoxBuilder(url: widget.imageAfter),
//                 Expanded(
//                   child: Center(
//                     child: _RatingBarBuilder(
//                       rating: afterRating,
//                       onChange: (value) => setState(() {
//                         afterRating = value;
//                       }),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//             AppSize.s30.height,
//             AppButton(
//               text: AppStrings.submit.tr(),
//               onPressed: afterRating == 0 || beforeRating == 0
//                   ? null
//                   : () => widget.onSubmit(
//                         beforeRating,
//                         afterRating,
//                       ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _OrderDetailRow extends StatelessWidget {
//   const _OrderDetailRow(
//       {super.key, required this.svg, required this.titel, required this.value});
//   final String svg;
//   final String titel;
//   final String value;
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         SvgPicture.asset(
//           svg,
//           height: AppSize.s30,
//         ),
//         AppSize.s10.width,
//         /* ------------------------------- First Part ------------------------------- */
//         Expanded(
//           flex: 3,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 titel,
//                 style: context.textTheme.labelMedium,
//               ),
//               AppSize.s5.height,
//               Text(
//                 value,
//                 style: context.textTheme.titleMedium,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _RatingBarBuilder extends StatelessWidget {
//   const _RatingBarBuilder(
//       {super.key,
//       required this.rating,
//       this.ignoreGestures = false,
//       required this.onChange});
//   final double rating;
//   final Function(double) onChange;
//   final bool ignoreGestures;
//   @override
//   Widget build(BuildContext context) {
//     return RatingBar(
//       initialRating: rating,
//       direction: Axis.horizontal,
//       allowHalfRating: false,
//       ignoreGestures: ignoreGestures,
//       onRatingUpdate: onChange,
//       itemCount: 5,
//       itemSize: AppSize.s40,
//       ratingWidget: RatingWidget(
//         full: const Icon(
//           Icons.star_rate_rounded,
//           color: ColorManager.primary,
//         ),
//         half: const Icon(
//           Icons.star_half_rounded,
//           color: ColorManager.primary,
//         ),
//         empty: const Icon(
//           Icons.star_rate_rounded,
//           color: ColorManager.grey2,
//         ),
//       ),
//     );
//   }
// }

// class _OrderServiceBuilder extends StatelessWidget {
//   const _OrderServiceBuilder({super.key, required this.service});
//   final String service;

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       shape: const RoundedRectangleBorder(),
//       /* -------------------------------------------------------------------------- */
//       /*                                   Leading                                  */
//       /* -------------------------------------------------------------------------- */
//       leading: Container(
//         padding: const EdgeInsets.all(AppPadding.p10),
//         decoration: BoxDecoration(
//           color: ColorManager.offWhite,
//           borderRadius: BorderRadius.circular(AppSize.s5),
//         ),
//         child: SvgPicture.asset(SvgAssets.sparkle),
//       ),
//       /* -------------------------------------------------------------------------- */
//       /*                                    Title                                   */
//       /* -------------------------------------------------------------------------- */
//       title: Text(service),
//     );
//   }
// }
