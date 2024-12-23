import 'package:cached_network_image/cached_network_image.dart';
import 'package:calendar_view/calendar_view.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../analysis/view/analysis_view.dart';
import '../../../common/widgets/app_list_tile.dart';
import '../../../common/widgets/chart_builder.dart';
import '../../../common/widgets/day_periods_selector.dart';
import '../../../common/widgets/header_report_builder.dart';
import '../../../common/widgets/horizontal_seperator.dart';
import '../../../common/widgets/reservation_item_builder.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../employees/create_employee/view/create_employee_view.dart';
import '../../../orders/assign_employee/view/assign_employee_view.dart';
import '../../../resources/assets_manager.dart';
import '../../../resources/routes_manager.dart';
import '../cubit/branch_details_cubit.dart';
import '../cubit/branch_details_states.dart';

class BranchDetailsView extends StatelessWidget {
  const BranchDetailsView({super.key, required this.branch});
  final Branch branch;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchDetailsCubit(
        branch,
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
      )
        // ..getReservations()
        ..getBranchReport()
        ..getComingOrders()
        ..getTopEmployees()
        ..getEmployees()
        ..getReport(),
      child: const _BranchDetailsViewBuilder(),
    );
  }
}

class _BranchDetailsViewBuilder extends StatelessWidget {
  const _BranchDetailsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchDetailsCubit, BranchDetailsStates>(
      builder: (context, state) {
        final cubit = BranchDetailsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */
          appBar: AppBar(
            leadingWidth: AppSize.s70,
            leading: Padding(
              padding: context.leadingPadding,
              child: const BackButton(),
            ),
            title: Text(cubit.branch.name),
            centerTitle: false,
            actions: [
              if (Constants.role != UserRole.ACCOUNTANT)
                TextButton.icon(
                  onPressed: () => context.push(
                    Routes.addReservation,
                    extra: [
                      cubit.branch,
                      (_) {},
                    ],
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
              cubit
                ..getBranchReport()
                ..getComingOrders()
                ..getEmployees()
                ..getReport()
                ..getTopEmployees();
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                  sliver: SliverToBoxAdapter(
                    child: ListTile(
                      /* -------------------------------------------------------------------------- */
                      /*                                    Image                                   */
                      /* -------------------------------------------------------------------------- */
                      leading: CircleAvatar(
                        backgroundImage:
                            CachedNetworkImageProvider(cubit.branch.image),
                      ),
                      /* -------------------------------------------------------------------------- */
                      /*                                    Title                                   */
                      /* -------------------------------------------------------------------------- */
                      title: Text(cubit.branch.name),
                      subtitle: GestureDetector(
                        onTap: () {
                          final uri = Uri.parse(cubit.branch.location);
                          launchUrl(uri);
                        },
                        child: Text(
                          AppStrings.openOnMap.tr(),
                          style: context.theme.listTileTheme.subtitleTextStyle
                              ?.copyWith(color: ColorManager.primary),
                        ),
                      ),
                      /* -------------------------------------------------------------------------- */
                      /*                                  Trailing                                  */
                      /* -------------------------------------------------------------------------- */
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => context.push(
                              Routes.addTimeFrame,
                              extra: [cubit.branch, (_) {}],
                            ),
                            icon: SvgPicture.asset(
                              SvgAssets.alarm,
                              height: AppSize.s25,
                            ),
                          ),
                          AppSize.s20.width,
                          if (Constants.role != UserRole.COORDINATOR)
                            IconButton(
                              onPressed: () => context.push(
                                Routes.branchCalendar,
                                extra: cubit.branch,
                              ),
                              icon: Image.asset(
                                IconsAssets.calendar,
                                height: AppSize.s27,
                                color: ColorManager.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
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
                /*                                   Revenue                                  */
                /* -------------------------------------------------------------------------- */

                /* -------------------------------------------------------------------------- */
                /*                                   Report                                   */
                /* -------------------------------------------------------------------------- */
                if (Constants.role != UserRole.COORDINATOR &&
                    Constants.role != UserRole.ARTISTMANAGER) ...[
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: ExpantionReportBuilder(
                        isLoading: cubit.loadingRepoort,
                        title: AppStrings.totalDeposits.tr(),
                        value: (cubit.totalDeposit).toString(),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s10.height),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: ExpantionReportBuilder(
                        isLoading: cubit.loadingRepoort,
                        title: AppStrings.totalRemaining.tr(),
                        value: (cubit.totalRemaining).toString(),
                        color: ColorManager.red,
                      ),
                    ),
                  ),
                ],

                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                   Reports                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: AnimatedCrossFade(
                      crossFadeState:
                          cubit.loadingReports || cubit.reports.isEmpty
                              ? CrossFadeState.showFirst
                              : CrossFadeState.showSecond,
                      duration: const Duration(milliseconds: 200),
                      firstChild: const SizedBox(),
                      secondChild: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.reports.tr(),
                            style: context.textTheme.headlineSmall,
                          ),
                          AppSize.s10.height,
                          Center(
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
                        ],
                      ),
                    ),
                  ),
                ),

                if (cubit.reports.isNotEmpty)
                  SliverToBoxAdapter(child: AppSize.s20.height),
                // /* -------------------------------------------------------------------------- */
                // /*                            Reservations Builder                            */
                // /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding: const EdgeInsets.all(AppPadding.p20),
                //   sliver: SliverToBoxAdapter(
                //     child: Text(
                //       AppStrings.reservations.tr(),
                //       textAlign: TextAlign.start,
                //       style: context.textTheme.headlineSmall,
                //     ),
                //   ),
                // ),
                // SliverPadding(
                //   padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                //   sliver: SliverGrid.extent(
                //     maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                //     crossAxisSpacing: AppSize.s10,
                //     mainAxisSpacing: AppSize.s10,
                //     childAspectRatio:
                //         cubit.loadingReservations ? 5.spMax : 2.3.spMax,
                //     children: List.generate(
                //       cubit.loadingReservations
                //           ? cubit.availableReservations.length + 4
                //           : cubit.availableReservations.length,
                //       (index) => index > cubit.availableReservations.length - 1
                //           ? ShimmerHelpers.listTileLoading()
                //           : /* ------------------------------ View Builder ------------------------------ */
                //           ReservationsItemBuilder(
                //               reservation: cubit.availableReservations[index],
                //               onTap: () => context.push(
                //                 Routes.reservationDetails,
                //                 extra: cubit.availableReservations[index],
                //               ),
                //             ),
                //     ),
                //   ),
                // ),

                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.topEmployees.tr(),
                      style: context.textTheme.headlineSmall,
                    ),
                  ),
                ),

                SliverToBoxAdapter(child: AppSize.s20.height),
                if (!cubit.loadingTopEmployees && cubit.topEmployees.isEmpty)
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        AppStrings.noEmployees.tr(),
                        style: context.textTheme.labelMedium,
                      ),
                    ),
                  ),
                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 5.spMax,
                  ),
                  itemCount:
                      cubit.loadingTopEmployees ? 4 : cubit.topEmployees.length,
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (index >= cubit.topEmployees.length) {
                      return ShimmerHelpers.listTileLoading();
                    }
                    /* ------------------------------ View Builder ------------------------------ */
                    return EmployeeListTile(
                      employee: cubit.topEmployees[index],
                      onTap: () => context.push(
                        Routes.employee,
                        extra: [
                          cubit.topEmployees[index],
                          cubit.onUpdateEmployee,
                        ],
                      ),
                    );
                  },
                ),
                SliverToBoxAdapter(child: AppSize.s40.height),
                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */
                if (cubit.canSeeEmployees) ...[
                  SliverPadding(
                    padding: const EdgeInsets.all(AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.employees.tr(),
                              textAlign: TextAlign.start,
                              style: context.textTheme.headlineSmall,
                            ),
                          ),
                          /* -------------------------------------------------------------------------- */
                          /*                                   See All                                  */
                          /* -------------------------------------------------------------------------- */
                          IconButton(
                            onPressed: () => context.push(
                              Routes.employees,
                              extra: cubit.branch,
                            ),
                            icon: Icon(
                              Icons.remove_red_eye_rounded,
                              color: ColorManager.primary,
                            ),
                          ),
                          if ((Constants.role != UserRole.ARTISTMANAGER &&
                              Constants.role != UserRole.ACCOUNTANT &&
                              !cubit.loadingEmployees)) ...[
                            /* -------------------------------------------------------------------------- */
                            /*                               Create Employee                              */
                            /* -------------------------------------------------------------------------- */
                            IconButton(
                              onPressed: () => showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                isDismissible: false,
                                barrierColor: ColorManager.primary,
                                builder: (context) => CreateEmployeeView(
                                  branch: cubit.branch,
                                  onCreateEmployee: cubit.onCreateEmployee,
                                ),
                              ),
                              icon: SvgPicture.asset(SvgAssets.userPlus),
                            ),

                            /* -------------------------------------------------------------------------- */
                            /*                               Assign Employee                              */
                            /* -------------------------------------------------------------------------- */
                            IconButton(
                              onPressed: () => showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                isDismissible: false,
                                barrierColor: ColorManager.primary,
                                builder: (context) => AssignEmployeesView(
                                  title: AppStrings.addEmployee.tr(),
                                  blockedEmployees: cubit.employees
                                      .map((item) => item.id)
                                      .toList(),
                                  onSelection: cubit.updateEmployee,
                                ),
                              ),
                              icon: SvgPicture.asset(SvgAssets.edit),
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s10.height),
                  if (cubit.employees.isEmpty && !cubit.loadingEmployees) ...[
                    SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          AppStrings.noEmployees.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ],
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    sliver: SliverGrid.extent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 5.spMax,
                      children: List.generate(
                          cubit.loadingEmployees
                              ? cubit.employees.length + 4
                              : cubit.employees.length, (index) {
                        if (index > cubit.employees.length - 1) {
                          return ShimmerHelpers.listTileLoading();
                        }

                        /* ------------------------------ View Builder ------------------------------ */
                        return EmployeeListTile(
                          employee: cubit.employees[index],
                          onTap: () => context.push(
                            Routes.employee,
                            extra: [
                              cubit.employees[index],
                              cubit.onUpdateEmployee,
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ],
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                             Reservation Orders                             */
                /* -------------------------------------------------------------------------- */
                // if (Constants.role != UserRole.ACCOUNTANT)
                ...[
                  SliverPadding(
                    padding: const EdgeInsets.all(AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.reservations.tr(),
                              textAlign: TextAlign.start,
                              style: context.textTheme.headlineSmall,
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.push(
                              Routes.orders,
                              extra: [cubit.branch.id],
                            ),
                            child: Text(
                              AppStrings.showMore.tr(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // SliverToBoxAdapter(child: AppSize.s10.height),
                  if (cubit.orders.isEmpty && !cubit.loadingOrders) ...[
                    SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          AppStrings.noOrders.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ],

                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    sliver: SliverGrid.extent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 4.5.spMax,
                      children: List.generate(
                          cubit.loadingOrders
                              ? cubit.orders.length + 4
                              : cubit.orders.length, (index) {
                        if (index > cubit.orders.length - 1) {
                          return ShimmerHelpers.listTileLoading();
                        }
                        /* ------------------------------ View Builder ------------------------------ */
                        return ReservationOrderListTime(
                          reservation: cubit.orders[index],
                          onTap: () => context
                              .push(
                                Routes.orderDetails,
                                extra: cubit.orders[index],
                              )
                              .then((_) => cubit.getBranchReport()),
                        );
                      }),
                    ),
                  ),
                ],

                // /* -------------------------------------------------------------------------- */
                // /*                                Orders table                                */
                // /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                //   sliver: SliverToBoxAdapter(
                //     child: Table(
                //       defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                //       border: const TableBorder(
                //         horizontalInside: BorderSide(
                //           color: Color.fromARGB(255, 174, 176, 186),
                //         ),
                //       ),
                //       children: [
                //         TableRow(
                //           decoration: BoxDecoration(
                //             color: ColorManager.primary,
                //             borderRadius: BorderRadius.circular(AppSize.s5),
                //           ),
                //           children: const [
                //             _CellItemBuilder(
                //               text: "Customer",
                //               color: ColorManager.white,
                //               fontWeight: FontWeightManager.semiBold,
                //             ),
                //             _CellItemBuilder(
                //               text: "Date",
                //               color: ColorManager.white,
                //               fontWeight: FontWeightManager.semiBold,
                //             ),
                //             _CellItemBuilder(
                //               text: "Servies",
                //               color: ColorManager.white,
                //               fontWeight: FontWeightManager.semiBold,
                //             ),
                //             _CellItemBuilder(
                //               text: "Status",
                //               color: ColorManager.white,
                //               fontWeight: FontWeightManager.semiBold,
                //             ),
                //             _CellItemBuilder(
                //               text: "Pay Method",
                //               color: ColorManager.white,
                //               fontWeight: FontWeightManager.semiBold,
                //             ),
                //           ],
                //         ),
                //         ...cubit.orders.map(
                //           (record) => TableRow(
                //             children: [
                //               _CellItemBuilder(
                //                 text: (record.customer?.fullName).orEmpty(),
                //               ),
                //               _CellItemBuilder(
                //                 text: IntlFormatter.dateFormat(record.date),
                //               ),
                //               _CellItemBuilder(
                //                 text: AppConstants.isArabic
                //                     ? record.serviceArabic
                //                     : record.serviceEnglish,
                //               ),
                //               _CellItemBuilder(
                //                 text: (record.status?.localName).orEmpty(),
                //                 color: record.status == OrderStatus.Canceled
                //                     ? ColorManager.red
                //                     : (record.status == OrderStatus.Done
                //                         ? ColorManager.green
                //                         : null),
                //               ),
                //               _CellItemBuilder(
                //                 text: (record.paymentStatus?.localName).orEmpty(),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                const SliverSafeArea(
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: AppSize.s20,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CellItemBuilder extends StatelessWidget {
  const _CellItemBuilder(
      {super.key, required this.text, this.color, this.fontWeight});
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.s40,
      child: Align(
        alignment: Alignment.center,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: fontWeight ?? FontWeightManager.medium,
          ),
        ),
      ),
    );
  }
}
