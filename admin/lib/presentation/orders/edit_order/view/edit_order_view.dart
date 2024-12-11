import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/items_selector_field.dart';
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
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../../../common/widgets/app_calendar.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../reservations/create_reservation/widgets/time_slots_builder.dart';
import '../../../resources/helpers.dart';
import '../../add_order_comment/view/add_comment_view.dart';
import '../../assign_employee/view/assign_employee_view.dart';
import '../cubit/edit_order_cubit.dart';
import '../cubit/edit_order_states.dart';

class EditOrderView extends StatelessWidget {
  const EditOrderView({super.key, required this.order, required this.onEdit});
  final ReservationOrder order;
  final Function(ReservationOrder) onEdit;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditOrderCubit(
        order,
        onEdit,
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
        ..getAvailableTimeSlot()
        ..getBranches(),
      child: const _EditOrderViewBuilder(),
    );
  }
}

class _EditOrderViewBuilder extends StatelessWidget {
  const _EditOrderViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditOrderCubit, EditOrderStates>(
      builder: (context, state) {
        final cubit = EditOrderCubit.get(context);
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
            title: Text(AppStrings.editOrder.tr()),
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */

          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: AppSize.s30.height),

              /* -------------------------------------------------------------------------- */
              /*                              change Branch UI                              */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: _TitleBuilder(
                  title: AppStrings.branchName.tr(),
                ),
              ),
              SliverToBoxAdapter(child: AppSize.s20.height),

              SliverToBoxAdapter(
                child: ConditionalBuilder(
                  condition: cubit.loadingBranches,
                  builder: (context) => ShimmerHelpers.getFieldShimmer(),
                  fallback: (context) => ItemsFieldSelector<Branch>(
                    fieldLabel: AppStrings.selectBranch.tr(),
                    values: cubit.availableBranches,
                    singleSelection: true,
                    showSelection: false,
                    controller: cubit.branchNameController,
                    selected: cubit.currentBranch == null
                        ? []
                        : [cubit.currentBranch!],
                    textBuilder: (b) => b.name,
                    onSave: (items) {
                      if (items.isNotEmpty) {
                        cubit.changeOrderBranch(items.first);
                      }
                    },
                  ),
                ),
              ),
              SliverToBoxAdapter(child: AppSize.s20.height),
              // /* -------------------------------------------------------------------------- */
              // /*                             Save Branch Button                             */
              // /* -------------------------------------------------------------------------- */
              // SliverToBoxAdapter(
              //   child: AppButton(
              //     text: AppStrings.save.tr(),
              //     onPressed: cubit.currentBranch != null
              //         ? cubit.saveOrderBranch
              //         : null,
              //   ),
              // ),
              // SliverToBoxAdapter(child: AppSize.s20.height),

              /* -------------------------------------------------------------------------- */
              /*                                Order Details                               */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: _TitleBuilder(
                  title: AppStrings.orderDetails.tr(),
                ),
              ),
              // SliverToBoxAdapter(child: AppSize.s20.height),
              /* -------------------------------------------------------------------------- */
              /*                                  Employee                                  */
              /* -------------------------------------------------------------------------- */
              if (cubit.order.paymentStatus == OrderPaymentStatus.Paid) ...[
                SliverToBoxAdapter(
                  child: GestureDetector(
                    onTap: Constants.role == UserRole.ARTIST ||
                            Constants.role == UserRole.RECEPTIONIST
                        ? null
                        : () => showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              useSafeArea: true,
                              isDismissible: false,
                              barrierColor: ColorManager.primary,
                              builder: (context) => AssignEmployeesView(
                                branchId: cubit.order.branch?.id,
                                role: UserRole.ARTIST,
                                onSelection: cubit.chnageArtist,
                                title: AppStrings.assignToArtist.tr(),
                                initialSelectionId: cubit.order.artist?.id,
                              ),
                            ),
                    child: TextFormField(
                      enabled: false,
                      controller: cubit.employeeController,
                      style: context.theme.inputDecorationTheme.labelStyle,
                      decoration: InputDecoration(
                        hintText: AppStrings.employee.tr(),
                        labelText: AppStrings.employee.tr(),
                        suffixIcon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorManager.grey4,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
              ],

              // /* -------------------------------------------------------------------------- */
              // /*                                Order Status                                */
              // /* -------------------------------------------------------------------------- */
              // SliverToBoxAdapter(
              //   child: ItemsFieldSelector<OrderStatus>(
              //     fieldLabel: AppStrings.orderStatus.tr(),
              //     values: OrderStatus.values,
              //     controller: TextEditingController(
              //         text: cubit.order.status?.localName),
              //     singleSelection: true,
              //     showSelection: false,
              //     selected:
              //         cubit.order.status == null ? [] : [cubit.order.status!],
              //     textBuilder: (item) => item.localName,
              //     onSave: (result) => result.isNotEmpty
              //         ? cubit.changeOrderStatus(result.first)
              //         : null,
              //   ),
              // ),
              // SliverToBoxAdapter(child: AppSize.s20.height),
              // /* -------------------------------------------------------------------------- */
              // /*                               Payment Status                               */
              // /* -------------------------------------------------------------------------- */
              // SliverToBoxAdapter(
              //   child: ItemsFieldSelector<OrderPaymentStatus>(
              //     fieldLabel: AppStrings.paymentStatus.tr(),
              //     values: OrderPaymentStatus.values,
              //     controller: TextEditingController(
              //         text: cubit.order.paymentStatus?.localName),
              //     singleSelection: true,
              //     showSelection: false,
              //     selected: cubit.order.paymentStatus == null
              //         ? []
              //         : [cubit.order.paymentStatus!],
              //     textBuilder: (item) => item.localName,
              //     onSave: (result) => result.isNotEmpty
              //         ? cubit.changPaymentStatus(result.first)
              //         : null,
              //   ),
              // ),
              SliverToBoxAdapter(child: AppSize.s20.height),
              /* -------------------------------------------------------------------------- */
              /*                                 Attachments                                */
              /* -------------------------------------------------------------------------- */

              /* -------------------------------------------------------------------------- */
              /*                               Caledar Builder                              */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: AppCalenderPicker(
                  selectedDay: cubit.caledarDay,
                  checkSlotDayAvailable: cubit.checkDateAvailable,
                  onDaySelection: cubit.changeDate,
                ),
              ),
              /* -------------------------------------------------------------------------- */
              /*                             Time Slot Selector                             */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: ConditionalBuilder(
                  condition: cubit.loadingAvaiableSlots,
                  builder: (context) => ShimmerHelpers.getFieldShimmer(),
                  fallback: (context) => Row(
                    children: [
                      Expanded(
                        child: TimeSlotWrapper(
                          selectedPeriod: cubit.selectedSlot,
                          periods: cubit.dateAvaiableTimeSlots,
                          onSelection: (slot) => cubit.changeTime(slot.from),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: AppSize.s40.height),
              SliverToBoxAdapter(
                child: AppButton(
                  text: AppStrings.save.tr(),
                  onPressed: cubit.selectedSlot != null
                      ? ((cubit.order.reservation?.rootosh ?? []).isEmpty
                          ? cubit.saveOrderBranch
                          : cubit.saveRootoshOrderDate)
                      : null,
                ),
              ),

              /* -------------------------------------------------------------------------- */
              /*                              Save Area Handler                             */
              /* -------------------------------------------------------------------------- */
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

class _TitleBuilder extends StatelessWidget {
  const _TitleBuilder({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppPadding.p16,
      ),
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s10),
      ),
      child: Center(
        child: Text(
          title,
          style: context.textTheme.titleLarge,
        ),
      ),
    );
  }
}

class _OrderServiceBuilder extends StatelessWidget {
  const _OrderServiceBuilder({super.key, required this.service});
  final String service;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(),
      /* -------------------------------------------------------------------------- */
      /*                                   Leading                                  */
      /* -------------------------------------------------------------------------- */
      leading: Container(
        padding: const EdgeInsets.all(AppPadding.p10),
        decoration: BoxDecoration(
          color: ColorManager.offWhite,
          borderRadius: BorderRadius.circular(AppSize.s5),
        ),
        child: SvgPicture.asset(SvgAssets.sparkle),
      ),
      /* -------------------------------------------------------------------------- */
      /*                                    Title                                   */
      /* -------------------------------------------------------------------------- */
      title: Text(service),
    );
  }
}
