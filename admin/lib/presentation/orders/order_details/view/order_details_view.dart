import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/app_list_tile.dart';
import 'package:easybook/presentation/common/widgets/expandable_scaffold_page_builder.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/orders/order_action_history/view/order_action_history_view.dart';
import 'package:easybook/presentation/orders/view/orders_view.dart';
import 'package:easybook/presentation/reservations/reservation_details/widgets/reservation_service_builder.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../../../common/widgets/comment_row_builder.dart';
import '../../../common/widgets/items_selector_field.dart';
import '../../../common/widgets/items_selector_selector.dart';
import '../../../common/widgets/items_sliding_selector.dart';
import '../../../common/widgets/reservation_item_builder.dart';
import '../../../reservations/create_reservation/widgets/reservation_image_picker.dart';
import '../../add_order_comment/view/add_comment_view.dart';
import '../../assign_employee/view/assign_employee_view.dart';
import '../cubit/order_details_cubit.dart';
import '../cubit/order_details_states.dart';
import '../widgets/past_comments_builder.dart';
import '../widgets/refund_view.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key, required this.order});
  final ReservationOrder order;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderDetailsCubit(
        order,
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..getOrderComment()
        ..getGiftCoupon()
        ..getCustomerComments(),
      child: const _OrderDetailsViewBuilder(),
    );
  }
}

class _OrderDetailsViewBuilder extends StatelessWidget {
  const _OrderDetailsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderDetailsCubit, OrderDetailsStates>(
      builder: (context, state) {
        final cubit = OrderDetailsCubit.get(context);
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
            actions: [
              /* -------------------------------------------------------------------------- */
              /*                              History Of Order                              */
              /* -------------------------------------------------------------------------- */
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => OrderActionHistoryView(
                      orderId: cubit.order.id,
                    ),
                  ),
                ),
                icon: Icon(
                  CupertinoIcons.arrow_counterclockwise,
                  color: ColorManager.primary,
                ),
              ),
              /* -------------------------------------------------------------------------- */
              /*                                 Edit Order                                 */
              /* -------------------------------------------------------------------------- */
              if (Constants.role != UserRole.ARTIST &&
                  (cubit.order.status == OrderStatus.Pending ||
                      cubit.order.status == OrderStatus.InQueue))
                IconButton(
                  onPressed: () => context.push(
                    Routes.editOrder,
                    extra: [
                      cubit.order,
                      cubit.onUpdateOrder,
                    ],
                  ),
                  icon: SvgPicture.asset(SvgAssets.edit),
                ),
              AppSize.s20.width,
            ],
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit.refreshOrderDetails(context),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: AppSize.s30.height),
                //      ┌──────────────────────────────────────────────────────────┐
                //                            Order Status Tag
                //      └──────────────────────────────────────────────────────────┘
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                  sliver: SliverToBoxAdapter(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: SizedBox(
                        width: AppSize.s90,
                        height: AppSize.s30,
                        child: OrderStatusBuilder(status: cubit.order.status),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                               Client Details                               */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                  sliver: SliverToBoxAdapter(
                    child: GestureDetector(
                      onTap: () => cubit.getCustomer(context),
                      // onTap: cubit.order.customer == null
                      //     ? null
                      //     : () => context.push(
                      //           Routes.customerDetails,
                      //           extra: cubit.order.customer!,
                      //         ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /* ------------------------------- Client Name ------------------------------ */
                          Text(
                            (cubit.order.customer?.fullName).orEmpty(),
                            style: context.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeightManager.medium,
                            ),
                          ),
                          AppSize.s10.height,
                          /* ------------------------------- Client Name ------------------------------ */
                          Text(
                            "${(cubit.order.customer?.countryCode).orEmpty()} ${(cubit.order.customer?.phoneNumber).orEmpty()}",
                            style: context.textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                                Order Status                                */
                /* -------------------------------------------------------------------------- */
                if (Constants.role != UserRole.COORDINATOR) ...[
                  SliverToBoxAdapter(
                      child: const HorizontalSeperator(margin: AppSize.s10)),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                    sliver: SliverToBoxAdapter(
                      child: AnimatedCrossFade(
                        crossFadeState:
                            cubit.order.status == OrderStatus.Reviewed
                                ? CrossFadeState.showFirst
                                : CrossFadeState.showSecond,
                        duration: const Duration(milliseconds: 200),
                        /* -------------------------------------------------------------------------- */
                        /*                                  Reviewed                                  */
                        /* -------------------------------------------------------------------------- */
                        firstChild: ListTile(
                          contentPadding: const EdgeInsets.all(AppPadding.p10),
                          leading: Image.asset(ImageAssets.success),
                          title: Text(AppStrings.reviewed.tr()),
                        ),
                        /* -------------------------------------------------------------------------- */
                        /*                               Payment Status                               */
                        /* -------------------------------------------------------------------------- */
                        secondChild: ConditionalBuilder(
                          condition: cubit.order.paymentStatus !=
                                  OrderPaymentStatus.Paid &&
                              cubit.order.status != OrderStatus.Canceled &&
                              cubit.order.status != OrderStatus.Abscent,
                          builder: (context) => _ChangeOrderStatusBuilder(
                            onPaid: (image) async {
                              if (cubit.paymentTypes.isEmpty) {
                                await cubit.getPaymentTypes(context);
                              }

                              showModalBottomSheet<PaymentMethod>(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                barrierColor: ColorManager.primary,
                                builder: (context) =>
                                    ItemsSelectorBuilder<PaymentMethod>(
                                  title: AppStrings.paymentMethod.tr(),
                                  values: cubit.paymentTypes,
                                  singleSelection: true,
                                  selected: [],
                                  textBuilder: (item) => AppConstants.isArabic
                                      ? item.arName
                                      : item.enName,
                                  onSave: (result) {
                                    if (result.isNotEmpty) {
                                      cubit.changPaymentStatus(
                                        OrderPaymentStatus.Paid,
                                        result.first.id,
                                        image,
                                      );
                                    }
                                  },
                                ),
                              );
                            },
                            onAbscent: () => cubit.changeOrderStatus(
                              OrderStatus.Abscent,
                              null,
                            ),
                            onCancel: (image) => cubit.changeOrderStatus(
                              OrderStatus.Canceled,
                              image,
                            ),
                          ),
                          /* -------------------------------------------------------------------------- */
                          /*                               Status Builder                               */
                          /* -------------------------------------------------------------------------- */
                          fallback: (context) {
                            bool canceled =
                                cubit.order.status == OrderStatus.Canceled;
                            bool refunded =
                                cubit.order.status == OrderStatus.Refuneded;
                            bool abscent =
                                cubit.order.status == OrderStatus.Abscent;
                            return ListTile(
                              leading: Icon(
                                canceled || refunded
                                    ? Icons.cancel
                                    : (abscent
                                        ? Icons.watch_later_outlined
                                        : Icons.check_box),
                                color: canceled || refunded
                                    ? ColorManager.red
                                    : (abscent
                                        ? ColorManager.indigo
                                        : ColorManager.green),
                              ),
                              title: Text(
                                canceled
                                    ? AppStrings.canceled.tr()
                                    : (refunded
                                        ? AppStrings.refunded.tr()
                                        : (abscent
                                            ? AppStrings.abscent.tr()
                                            : AppStrings.paid.tr())),
                              ),
                              trailing: (refunded)
                                  ? null
                                  /* ------------------------ Cancel After Confirmarion ----------------------- */
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: AppPadding.p10),
                                      child: SizedBox(
                                        width: AppSize.s120,
                                        child: AppButton(
                                          background: ColorManager.red,
                                          text: AppStrings.refund.tr(),
                                          onPressed: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              useSafeArea: true,
                                              isDismissible: false,
                                              barrierColor:
                                                  ColorManager.primary,
                                              builder: (context) =>
                                                  RefundViewBuilder(
                                                onConfirm: (amout, reason,
                                                    image) async {
                                                  /* -------------------------------------------------------------------------- */
                                                  /*                                 No Receipt                                 */
                                                  /* -------------------------------------------------------------------------- */
                                                  if (image == null) {
                                                    cubit.refundOrder(
                                                      amout,
                                                      reason,
                                                      null,
                                                      image,
                                                    );
                                                    return;
                                                  }

                                                  /* -------------------------------------------------------------------------- */
                                                  /*                         Choose Payment Method First                        */
                                                  /* -------------------------------------------------------------------------- */
                                                  if (cubit
                                                      .paymentTypes.isEmpty) {
                                                    await cubit.getPaymentTypes(
                                                        context);
                                                  }
                                                  showModalBottomSheet<
                                                      PaymentMethod>(
                                                    context: context,
                                                    isScrollControlled: true,
                                                    useSafeArea: true,
                                                    barrierColor:
                                                        ColorManager.primary,
                                                    builder: (context) =>
                                                        ItemsSelectorBuilder<
                                                            PaymentMethod>(
                                                      title: AppStrings
                                                          .paymentMethod
                                                          .tr(),
                                                      values:
                                                          cubit.paymentTypes,
                                                      singleSelection: true,
                                                      selected: [],
                                                      textBuilder: (item) =>
                                                          AppConstants.isArabic
                                                              ? item.arName
                                                              : item.enName,
                                                      onSave: (result) {
                                                        if (result.isNotEmpty) {
                                                          cubit.refundOrder(
                                                            amout,
                                                            reason,
                                                            result.first.id,
                                                            image,
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],

                /* -------------------------------------------------------------------------- */
                /*                         Add Receipt After Refunded                         */
                /* -------------------------------------------------------------------------- */
                if (cubit.order.status == OrderStatus.Refuneded &&
                    Constants.role == UserRole.ACCOUNTANT) ...[
                  SliverToBoxAdapter(
                      child: const HorizontalSeperator(margin: AppSize.s10)),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                    sliver: SliverToBoxAdapter(
                      child: ReservationImagePicker(
                        title: cubit.order.refundReason.orEmpty(),
                        enabled: cubit.order.refundReceipt == null,
                        leading: cubit.order.refundReceipt == null
                            ? null
                            : GestureDetector(
                                onTap: () => showImageViewer(
                                  context,
                                  CachedNetworkImageProvider(
                                      cubit.order.refundReceipt!),
                                ),
                                child: Container(
                                  width: AppSize.s50,
                                  height: AppSize.s50,
                                  decoration: BoxDecoration(
                                      color: ColorManager.offWhite,
                                      borderRadius:
                                          BorderRadius.circular(AppSize.s10),
                                      image: DecorationImage(
                                        image: CachedNetworkImageProvider(
                                            cubit.order.refundReceipt!),
                                      )),
                                ),
                              ),
                        onPick: (pickedFile) async {
                          /* -------------------------------------------------------------------------- */
                          /*                         Choose Payment Method First                        */
                          /* -------------------------------------------------------------------------- */
                          if (cubit.paymentTypes.isEmpty) {
                            await cubit.getPaymentTypes(context);
                          }
                          showModalBottomSheet<PaymentMethod>(
                            context: context,
                            isScrollControlled: true,
                            useSafeArea: true,
                            barrierColor: ColorManager.primary,
                            builder: (context) =>
                                ItemsSelectorBuilder<PaymentMethod>(
                              title: AppStrings.paymentMethod.tr(),
                              values: cubit.paymentTypes,
                              singleSelection: true,
                              selected: [],
                              textBuilder: (item) => AppConstants.isArabic
                                  ? item.arName
                                  : item.enName,
                              onSave: (result) {
                                if (result.isNotEmpty) {
                                  cubit.refundOrder(
                                    "0",
                                    cubit.order.refundReason.orEmpty(),
                                    result.first.id,
                                    pickedFile,
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],

                /* -------------------------------------------------------------------------- */
                /*                              Assign To Artist                              */
                /* -------------------------------------------------------------------------- */
                if (cubit.order.status == OrderStatus.Pending &&
                    Constants.role != UserRole.COORDINATOR)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p20,
                      vertical: AppPadding.p10,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: AnimatedCrossFade(
                        crossFadeState:
                            cubit.order.paymentStatus == OrderPaymentStatus.Paid
                                ? CrossFadeState.showFirst
                                : CrossFadeState.showSecond,
                        duration: const Duration(milliseconds: 200),
                        firstChild: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p10,
                            vertical: AppPadding.p20,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorManager.grey1),
                            borderRadius: BorderRadius.circular(AppSize.s20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.assignToArtist.tr(),
                              ),
                              AppSize.s20.height,
                              AppButton(
                                text: AppStrings.assignToArtist.tr(),
                                onPressed: () => showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  useSafeArea: true,
                                  isDismissible: false,
                                  barrierColor: ColorManager.primary,
                                  builder: (context) => AssignEmployeesView(
                                    branchId: cubit.order.branch?.id,
                                    onSelection: cubit.chnageArtist,
                                    role: UserRole.ARTIST,
                                    title: AppStrings.assignToArtist.tr(),
                                    initialSelectionId: cubit.order.artist?.id,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        secondChild: const SizedBox(),
                      ),
                    ),
                  ),

                /* -------------------------------------------------------------------------- */
                /*                                Order Details                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const HorizontalSeperator(margin: AppSize.s10),
                        /* --------------------------------- Branch --------------------------------- */

                        _OrderDetailRow(
                          svg: SvgAssets.userPlus,
                          titel: AppStrings.createdBy.tr(),
                          value: (cubit.order.createdBy?.username).orEmpty(),
                        ),
                        const HorizontalSeperator(margin: AppSize.s20),
                        if ((cubit.order.confirmedBy?.enName)
                            .orEmpty()
                            .isNotEmpty) ...[
                          _OrderDetailRow(
                            svg: SvgAssets.userPlus,
                            titel: AppStrings.confirmedBy.tr(),
                            value: (cubit.order.confirmedBy?.enName).orEmpty(),
                          ),
                          const HorizontalSeperator(margin: AppSize.s20),
                        ],

                        /* --------------------------------- Branch --------------------------------- */
                        _OrderDetailRow(
                          svg: SvgAssets.locationPin,
                          titel: AppStrings.branchName.tr(),
                          value: (cubit.order.branch?.name).orEmpty(),
                        ),
                        const HorizontalSeperator(margin: AppSize.s20),

                        /* ---------------------------------- Date ---------------------------------- */
                        if (cubit.order.reservation != null) ...[
                          _OrderDetailRow(
                            svg: SvgAssets.calendarCheck,
                            titel: AppStrings.startDate.tr(),
                            value: IntlFormatter.dateTimeFormat(
                              cubit.order.reservation!.startTime.toLocal(),
                            ),
                          ),
                          const HorizontalSeperator(margin: AppSize.s20),
                          _OrderDetailRow(
                            svg: SvgAssets.calendarCheck,
                            titel: AppStrings.endTime.tr(),
                            value: IntlFormatter.dateTimeFormat(
                              cubit.order.reservation!.endTime.toLocal(),
                            ),
                          ),
                          const HorizontalSeperator(margin: AppSize.s20),
                        ],
                        /* ------------------------------ Waiting Time ------------------------------ */
                        if (cubit.order.assignedAt != null)
                          _OrderDetailRow(
                            svg: SvgAssets.alarm,
                            titel: AppStrings.waitingTime.tr(),
                            value: cubit.getWaitingTime(),
                          ),

                        // /* ---------------------------------- time ---------------------------------- */
                        // _OrderDetailRow(
                        //   svg: SvgAssets.alarm,
                        //   titel: AppStrings.startTime.tr(),
                        //   value:
                        //       "${IntlFormatter.timeFormat(cubit.order.startTime)} - ${IntlFormatter.timeFormat(cubit.order.endTime)}",
                        // ),
                        // const HorizontalSeperator(margin: AppSize.s40),
                      ],
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                               Slider Builder                               */
                /* -------------------------------------------------------------------------- */
                SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppPadding.p15,
                      horizontal: AppPadding.p15,
                    ),
                    scrollDirection: Axis.horizontal,
                    child: ItemsSlidingSelector<String>(
                      selected: cubit.selectedSlider,
                      onChange: cubit.changeSliderSelection,
                      children: [
                        AppStrings.services,
                        AppStrings.confirmedEmployee,
                        AppStrings.artist,
                        AppStrings.comment,
                        AppStrings.receipt,
                        AppStrings.attachments,
                        if (cubit.giftCoupon != null &&
                            cubit.giftCoupon!.leftServices.isNotEmpty)
                          AppStrings.coupon,
                      ],
                      textBuilder: (b) => b.tr(),
                    ),
                  ),
                ),
                /* -------------------------------------------------------------------------- */
                /*                                Item Selector                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                  sliver: SliverToBoxAdapter(
                    child: ExpandablePageView(
                      controller: cubit.sliderController,
                      children: [
                        /* -------------------------------------------------------------------------- */
                        /*                                  Services                                  */
                        /* -------------------------------------------------------------------------- */
                        _ServicesBuilder(
                          services: cubit.order.reservation?.services ?? [],
                          rootosh: cubit.order.reservation?.rootosh ?? [],
                        ),
                        /* -------------------------------------------------------------------------- */
                        /*                                Receptionist                                */
                        /* -------------------------------------------------------------------------- */
                        _ArtistBuilder(artist: cubit.order.confirmedBy),

                        /* -------------------------------------------------------------------------- */
                        /*                                   Artist                                   */
                        /* -------------------------------------------------------------------------- */
                        _ArtistBuilder(artist: cubit.order.artist),
                        /* -------------------------------------------------------------------------- */
                        /*                                   Comment                                  */
                        /* -------------------------------------------------------------------------- */
                        Column(
                          children: [
                            _CommentViewBuilder(
                              orderId: cubit.order.id,
                              loading: cubit.isLoadingComment,
                              error: cubit.isCommentError,
                              isArtist: cubit.isArtist,
                              isFirstTime: cubit.availableComments.isEmpty ||
                                  (cubit.comment != null &&
                                      (!cubit.availableComments.first.createdAt
                                          .difference(cubit.comment!.createdAt)
                                          .isNegative)),
                              comment: cubit.comment,
                              onRating: cubit.submitRating,
                              onOrderComment: cubit.setOrderComment,
                              onRefresh: cubit.getOrderComment,
                            ),
                            AppSize.s20.height,
                            PastCustomerComments(
                              isLoading: cubit.loadingPastComments,
                              comments: cubit.availableComments,
                            ),
                          ],
                        ),
                        /* -------------------------------------------------------------------------- */
                        /*                               Receipt Builder                              */
                        /* -------------------------------------------------------------------------- */
                        Column(
                          children: [
                            if (cubit.order.status ==
                                OrderStatus.Refuneded) ...[
                              /* ----------------------------- Client Receipt ----------------------------- */
                              ListTile(
                                onTap: () =>
                                    cubit.createRefundReceipt(context, true),
                                shape: const RoundedRectangleBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: AppPadding.p20),
                                leading: const CircleAvatar(
                                  radius: AppSize.s25,
                                  backgroundColor: ColorManager.transparent,
                                  backgroundImage:
                                      AssetImage(ImageAssets.success),
                                ),
                                /* ---------------------------------- Title --------------------------------- */
                                title: Text(AppStrings.refunded.tr()),
                                /* ------------------------------- Sub- Title ------------------------------- */
                                // subtitle: Text(
                                //     IntlFormatter.dateFormat(cubit.order.date)),
                              ),
                              HorizontalSeperator(),
                            ],
                            /* ----------------------------- Client Receipt ----------------------------- */
                            ListTile(
                              onTap: () => cubit.createReceipt(context, false),
                              shape: const RoundedRectangleBorder(),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppPadding.p20),
                              leading: const CircleAvatar(
                                radius: AppSize.s25,
                                backgroundColor: ColorManager.transparent,
                                backgroundImage:
                                    AssetImage(ImageAssets.success),
                              ),
                              /* ---------------------------------- Title --------------------------------- */
                              title: Text(AppStrings.clientReceipt.tr()),
                              /* ------------------------------- Sub- Title ------------------------------- */
                              subtitle: Text(
                                  IntlFormatter.dateFormat(cubit.order.date)),
                            ),
                            HorizontalSeperator(),
                            /* --------------------------- Accountant Receipt --------------------------- */
                            ListTile(
                              onTap: () => cubit.createReceipt(context, true),
                              shape: const RoundedRectangleBorder(),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppPadding.p20),
                              leading: const CircleAvatar(
                                radius: AppSize.s25,
                                backgroundColor: ColorManager.transparent,
                                backgroundImage:
                                    AssetImage(ImageAssets.success),
                              ),
                              /* ---------------------------------- Title --------------------------------- */
                              title: Text(AppStrings.accountantReceipt.tr()),
                              /* ------------------------------- Sub- Title ------------------------------- */
                              subtitle: Text(
                                IntlFormatter.dateFormat(cubit.order.date),
                              ),
                            ),
                          ],
                        ),

                        /* -------------------------------------------------------------------------- */
                        /*                                 Attachments                                */
                        /* -------------------------------------------------------------------------- */
                        Column(
                          children: [
                            /* -------------------------------------------------------------------------- */
                            /*                              Confirm Paymemnt                              */
                            /* -------------------------------------------------------------------------- */
                            if ((cubit.order.confirmPayemntReceipt)
                                .orEmpty()
                                .isNotEmpty) ...[
                              /* ----------------------------- Client Receipt ----------------------------- */
                              ListTile(
                                onTap: () => showImageViewer(
                                    context,
                                    CachedNetworkImageProvider(
                                        cubit.order.confirmPayemntReceipt!)),
                                shape: const RoundedRectangleBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: AppPadding.p20),
                                leading: CircleAvatar(
                                  radius: AppSize.s25,
                                  backgroundColor: ColorManager.transparent,
                                  backgroundImage: CachedNetworkImageProvider(
                                      cubit.order.confirmPayemntReceipt!),
                                ),
                                /* ---------------------------------- Title --------------------------------- */
                                title:
                                    Text(AppStrings.confirmationReceipt.tr()),
                                /* ------------------------------- Sub- Title ------------------------------- */
                                // subtitle: Text(
                                //     IntlFormatter.dateFormat(cubit.order.date)),
                              ),
                              HorizontalSeperator(),
                            ],

                            /* -------------------------------------------------------------------------- */
                            /*                                   Depoist                                  */
                            /* -------------------------------------------------------------------------- */
                            if ((cubit.order.reservation?.depositContent)
                                .orEmpty()
                                .isNotEmpty) ...[
                              /* ----------------------------- Client Receipt ----------------------------- */
                              ListTile(
                                onTap: () => showImageViewer(
                                    context,
                                    CachedNetworkImageProvider(cubit
                                        .order.reservation!.depositContent)),
                                shape: const RoundedRectangleBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: AppPadding.p20),
                                leading: CircleAvatar(
                                  radius: AppSize.s25,
                                  backgroundColor: ColorManager.transparent,
                                  backgroundImage: CachedNetworkImageProvider(
                                      cubit.order.reservation!.depositContent),
                                ),
                                /* ---------------------------------- Title --------------------------------- */
                                title: Text(AppStrings.depositReceipt.tr()),
                                /* ------------------------------- Sub- Title ------------------------------- */
                                // subtitle: Text(
                                //     IntlFormatter.dateFormat(cubit.order.date)),
                              ),
                              HorizontalSeperator(),
                            ],
                          ],
                        ),

                        /* -------------------------------------------------------------------------- */
                        /*                                   Coupon                                   */
                        /* -------------------------------------------------------------------------- */
                        ConditionalBuilder(
                          condition: cubit.loadingGiftCoupon,
                          builder: (context) =>
                              ShimmerHelpers.getFieldShimmer(),
                          fallback: (context) => ListTile(
                            onTap: () => cubit.openCoupon(context),
                            shape: const RoundedRectangleBorder(),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p20),
                            leading: const CircleAvatar(
                              radius: AppSize.s25,
                              backgroundColor: ColorManager.transparent,
                              backgroundImage: AssetImage(ImageAssets.success),
                            ),
                            /* ---------------------------------- Title --------------------------------- */
                            title: Text(AppStrings.coupon.tr()),
                            /* ------------------------------- Sub- Title ------------------------------- */
                            subtitle:
                                Text((cubit.giftCoupon?.couponCode).orEmpty()),
                            trailing: (cubit.giftCoupon?.couponCode)
                                    .orEmpty()
                                    .isNotEmpty
                                ? IconButton(
                                    onPressed: () => Share.share(
                                      (cubit.giftCoupon?.couponCode).orEmpty(),
                                      subject:
                                          "${(cubit.order.customer?.name).orEmpty()}'s ${AppStrings.coupon.tr()}",
                                    ),
                                    icon: const Icon(
                                      CupertinoIcons.share,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                              Services Builder                              */
                /* -------------------------------------------------------------------------- */

                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                              Assign To Artist                              */
                /* -------------------------------------------------------------------------- */

                // if (Constants.role == UserRole.SUPERADMIN ||
                //     Constants.role == UserRole.ADMIN)
                //   SliverToBoxAdapter(
                //     child: AppButton(
                //       text: AppStrings.assignToArtist.tr(),
                //       background: ColorManager.backgroundColor.withOpacity(0.5),
                //       textColor: ColorManager.primary,
                //       onPressed: () => showModalBottomSheet(
                //         context: context,
                //         isScrollControlled: true,
                //         useSafeArea: true,
                //         isDismissible: false,
                //         barrierColor: ColorManager.primary,
                //         builder: (context) => AssignEmployeesView(
                //           branchId: null,
                //           onSelection: (_) {},
                //         ),
                //       ),
                //     ),
                //   ),

                /* -------------------------------------------------------------------------- */
                /*                                   Artist                                   */
                /* -------------------------------------------------------------------------- */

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

class _OrderActionButton extends StatelessWidget {
  const _OrderActionButton(
      {super.key, required this.title, required this.onPressed, this.content});
  final String title;
  final List<Widget>? content;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p20,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: ColorManager.grey1),
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textTheme.titleLarge,
          ),
          AppSize.s20.height,
          ...content ?? [],
          if (content != null) AppSize.s20.height,
          AppButton(
            text: title,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}

class _ErrorCommentView extends StatelessWidget {
  const _ErrorCommentView({super.key, required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p20,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        children: [
          Center(child: Text(AppStrings.defaultError.tr())),
          AppSize.s20.height,
          IconButton(
            onPressed: onRefresh,
            icon: const Icon(
              Icons.refresh,
              color: ColorManager.primary,
            ),
          ),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                Slider Items                                */
/* -------------------------------------------------------------------------- */
class _ServicesBuilder extends StatelessWidget {
  const _ServicesBuilder(
      {super.key, required this.services, required this.rootosh});
  final List<SystemService> services;
  final List<Rootosh> rootosh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /* -------------------------------------------------------------------------- */
        /*                                  Services                                  */
        /* -------------------------------------------------------------------------- */

        Text(
          AppStrings.services.tr(),
          style: context.textTheme.titleLarge,
        ),
        AppSize.s10.height,
        if (services.isEmpty) const Center(child: Text("-")),
        for (int i = 0; i < services.length; i++)
          Column(
            children: [
              ReservationServiceBuilder(
                service: services[i],
                showPrice: false,
              ),
              if (i != services.length - 1) const HorizontalSeperator()
            ],
          ),

        /* -------------------------------------------------------------------------- */
        /*                                   Rootosh                                  */
        /* -------------------------------------------------------------------------- */
        if (rootosh.isNotEmpty) ...[
          Text(
            AppStrings.rootosh.tr(),
            style: context.textTheme.titleLarge,
          ),
          AppSize.s10.height,
          if (rootosh.isEmpty) const Center(child: Text("-")),
          for (int i = 0; i < rootosh.length; i++)
            Column(
              children: [
                ServiceRootoshBuilder(
                  rootosh: rootosh[i],
                  // showPrice: false/,
                ),
                if (i != services.length - 1) const HorizontalSeperator()
              ],
            ),
        ],
      ],
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Comment Builder                              */
/* -------------------------------------------------------------------------- */
class _CommentViewBuilder extends StatelessWidget {
  const _CommentViewBuilder({
    super.key,
    required this.orderId,
    required this.loading,
    required this.error,
    required this.isArtist,
    required this.isFirstTime,
    this.comment,
    this.onRating,
    required this.onOrderComment,
    required this.onRefresh,
  });
  final String orderId;
  final bool loading;
  final bool error;
  final bool isArtist;
  final bool isFirstTime;
  final OrderComment? comment;
  final Function(BuildContext, double, double, String, String)? onRating;
  final Function(OrderComment) onOrderComment;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.comment.tr(),
          style: context.textTheme.titleLarge,
        ),
        AppSize.s20.height,
        ConditionalBuilder(
          condition: loading,
          builder: (context) => ShimmerHelpers.getFieldShimmer(),
          fallback: (context) => AnimatedCrossFade(
            duration: const Duration(milliseconds: 200),
            crossFadeState:
                error ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            firstChild: _ErrorCommentView(onRefresh: onRefresh),
            secondChild: ConditionalBuilder(
              condition: comment == null,
              fallback: (context) => CommentItemBuilder(
                comment: comment!,
                isFirstTime: isFirstTime,
                loadingReview: false,
                onRating: Constants.role == UserRole.ARTISTMANAGER &&
                        !(comment!.reviews.isNotEmpty)
                    ? onRating
                    : null,
              ),
              builder: (context) => _EmptyCommentView(
                onAdd: !isArtist
                    ? null
                    : () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          useSafeArea: true,
                          isDismissible: false,
                          barrierColor: ColorManager.primary,
                          builder: (context) => OrderCommentView(
                            order: orderId,
                            onOrderComment: onOrderComment,
                          ),
                        ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Artist Builder                               */
/* -------------------------------------------------------------------------- */
class _ArtistBuilder extends StatelessWidget {
  const _ArtistBuilder({super.key, this.artist});
  final Employee? artist;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.employee.tr(),
          style: context.textTheme.titleLarge,
        ),
        AppSize.s20.height,
        ConditionalBuilder(
          condition: (artist?.id).orEmpty().isEmpty,
          builder: (context) => _EmptyItemMessageBuilder(
              message: "${AppStrings.no.tr()} ${AppStrings.employee.tr()}"),
          fallback: (context) => ListTile(
            onTap: () => context.push(
              Routes.employee,
              extra: [
                artist!,
                (_) {},
              ],
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: AppPadding.p10),
            leading: CircleAvatar(
              backgroundColor: ColorManager.offWhite,
              backgroundImage: (artist?.image).orEmpty().isEmpty
                  ? null
                  : CachedNetworkImageProvider(
                      (artist?.image).orEmpty(),
                    ),
            ),
            title: Text(
              (artist?.enName).orEmpty(),
            ),
            subtitle: Text(
              (artist?.role).orEmpty(),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyCommentView extends StatelessWidget {
  const _EmptyCommentView({super.key, required this.onAdd});
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p20,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        children: [
          Center(child: Text(AppStrings.noComment.tr())),
          // if (onAdd != null) ...[
          //   AppSize.s20.height,
          //   AppButton(
          //     text: AppStrings.addCommnet.tr(),
          //     onPressed: onAdd,
          //   ),
          // ],
        ],
      ),
    );
  }
}

class _EmptyItemMessageBuilder extends StatelessWidget {
  const _EmptyItemMessageBuilder({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p20,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Center(child: Text(message)),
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

/* -------------------------------------------------------------------------- */
/*                             Confrim Cancelation                            */
/* -------------------------------------------------------------------------- */
class _ConfrimByImageBuilder extends StatefulWidget {
  const _ConfrimByImageBuilder(
      {super.key, required this.onConfirm, required this.imageRequired});
  final bool imageRequired;
  final Function(File?) onConfirm;

  @override
  State<_ConfrimByImageBuilder> createState() => _ConfrimByImageBuilderState();
}

class _ConfrimByImageBuilderState extends State<_ConfrimByImageBuilder> {
  File? file;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppPadding.p40,
        horizontal: AppPadding.p20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.uploadImage.tr(),
            style: context.textTheme.titleLarge,
          ),
          AppSize.s20.height,
          ReservationImagePicker(
            selected: file,
            onPick: (image) => setState(() {
              file = image;
            }),
          ),
          AppSize.s20.height,
          AppButton(
            text: AppStrings.confirm.tr(),
            onPressed: file == null && widget.imageRequired
                ? null
                : () => {Navigator.pop(context), widget.onConfirm(file)},
          )
        ],
      ),
    );
  }
}

class _ChangeOrderStatusBuilder extends StatelessWidget {
  const _ChangeOrderStatusBuilder({
    required this.onPaid,
    required this.onAbscent,
    required this.onCancel,
  });
  final Function(File) onPaid;
  final VoidCallback onAbscent;
  final Function(File?) onCancel;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p20,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: ColorManager.grey1),
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.paymentStatus.tr(),
            style: context.textTheme.titleLarge,
          ),
          AppSize.s10.height,

          /* -------------------------------------------------------------------------- */
          /*                                     Pay                                    */
          /* -------------------------------------------------------------------------- */
          AppButton(
            background: ColorManager.green,
            text: AppStrings.paid.tr(),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => _ConfrimByImageBuilder(
                  onConfirm: (image) => onPaid(image!),
                  imageRequired: true,
                ),
              );
            },
          ),
          AppSize.s10.height,

          /* -------------------------------------------------------------------------- */
          /*                                   Absecnt                                  */
          /* -------------------------------------------------------------------------- */
          AppButton(
              background: ColorManager.indigo,
              text: AppStrings.abscent.tr(),
              onPressed: () {
                DialogsHelper.showActionConfirm(
                  context,
                  message: AppStrings.abscent.tr(),
                  onConfirm: () => onAbscent.call(),
                );
              }),
          AppSize.s10.height,
          /* -------------------------------------------------------------------------- */
          /*                                   Cancel                                   */
          /* -------------------------------------------------------------------------- */
          AppButton(
              background: ColorManager.red,
              text: AppStrings.canceled.tr(),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => _ConfrimByImageBuilder(
                    imageRequired: false,
                    onConfirm: (image) => DialogsHelper.showActionConfirm(
                      context,
                      message: AppStrings.canceled.tr(),
                      onConfirm: () => onCancel.call(image),
                    ),
                  ),
                );
              }),
        ],
      ),
    );
  }
}
