import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../app/constants.dart';
import '../../admin_panel/view/admin_panel_view.dart';
import '../../common/widgets/app_list_tile.dart';
import '../../common/widgets/chart_builder.dart';
import '../../common/widgets/header_report_builder.dart';
import '../../common/widgets/language_switcher.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../common/widgets/shimmers.dart';
import '../../cubit/app_cubit.dart';
import '../../resources/color_manager.dart';
import '../../resources/routes_manager.dart';
import '../cubit/financial_cubit.dart';
import '../cubit/financial_states.dart';

class FinancialView extends StatelessWidget {
  const FinancialView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FinancialCubit(
        AppCubit.get(context),
        instance(),
        instance(),
      )
        ..getOrdersFinancialReport()
        ..getEmployees(),
      child: const _FinancialViewBuilder(),
    );
  }
}

class _FinancialViewBuilder extends StatelessWidget {
  const _FinancialViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FinancialCubit, FinancialStates>(
      builder: (context, state) {
        final cubit = FinancialCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              AppStrings.financial.tr(),
              style: context.textTheme.headlineMedium,
            ),
          ),

          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => {
              cubit
                ..getOrdersFinancialReport(force: true)
                ..getEmployees(),
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                                 Date Filter                                */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: ConstrainedBox(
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
                                4,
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
                SliverToBoxAdapter(child: AppSize.s40.height),

                /* -------------------------------------------------------------------------- */
                /*                               Ammout Summary                               */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.amountStatus.tr(),
                          style: context.textTheme.headlineSmall,
                        ),
                        AppSize.s10.height,
                        ExpantionReportBuilder(
                          isLoading: cubit.loadingReports,
                          title: AppStrings.totalRevenue.tr(),
                          value:
                              (cubit.financialOrders?.totalRevenue).orEmpty(),
                        ),
                        AppSize.s10.height,
                        DoubleExpantionReportBuilder(
                          showCurrency: false,
                          isLoading: cubit.loadingReports,
                          color1: ColorManager.orange,
                          title1: AppStrings.pending.tr(),
                          value1: (cubit
                                  .financialOrders?.orderStatusCounts?.pending
                                  .toString())
                              .orEmpty(),
                          color2: ColorManager.red,
                          title2: AppStrings.canceled.tr(),
                          value2: (cubit
                                  .financialOrders?.orderStatusCounts?.canceled
                                  .toString())
                              .orEmpty(),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s40.height),
                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */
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
                if (!cubit.loadingEmployees && cubit.topEmployees.isEmpty)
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
                          AppStrings.noEmployees.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 5.spMax,
                  ),
                  itemCount:
                      cubit.loadingEmployees ? 4 : cubit.topEmployees.length,
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (index >= cubit.topEmployees.length) {
                      return ShimmerHelpers.listTileLoading();
                    }
                    /* ------------------------------ View Builder ------------------------------ */
                    return _EmployeeListTile(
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
                /*                              Latest Tranctions                             */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.latestTransactions.tr(),
                            style: context.textTheme.headlineSmall,
                          ),
                        ),
                        AppSize.s10.width,
                        TextButton(
                          onPressed: () => context.push(Routes.receipts),
                          child: Text(
                            AppStrings.showMore.tr(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!cubit.loadingReports &&
                    (cubit.financialOrders?.orderReports.length).orZero() == 0)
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
                          AppStrings.noReceipts.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                             Latest Transactions                            */
                /* -------------------------------------------------------------------------- */

                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 6.spMax,
                  ),
                  itemCount:
                      (cubit.financialOrders?.orderReports.length).orZero(),
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (cubit.loadingReports) {
                      return ShimmerHelpers.listTileLoading();
                    }

                    final tranaction =
                        cubit.financialOrders?.orderReports[index];
                    bool hard = (tranaction?.refundAmount).orZero() > 0;
                    String value =
                        ((hard ? tranaction?.refundAmount : tranaction?.revenue)
                                .toString())
                            .orEmpty();

                    /* ------------------------------ View Builder ------------------------------ */
                    return ListTile(
                      shape: const RoundedRectangleBorder(),
                      /* -------------------------------------------------------------------------- */
                      /*                                   Leading                                  */
                      /* -------------------------------------------------------------------------- */
                      leading: ServiceIconSigma(
                        background:
                            hard ? ColorManager.red : ColorManager.green,
                        svg: SvgAssets.moneyTransfer,
                        color: ColorManager.white,
                      ),
                      title: Text("$value ${AppStrings.sar.tr()}"),
                    );
                  },
                ),

                /* -------------------------------------------------------------------------- */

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

class DateButtonPicker extends StatelessWidget {
  const DateButtonPicker(
      {super.key,
      required this.title,
      required this.current,
      required this.onChange});
  final String title;
  final DateTime current;
  final Function(DateTime) onChange;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: context.textTheme.labelMedium,
        ),
        AppSize.s5.width,
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              showDatePicker(
                context: context,
                initialDate: current,
                firstDate: DateTime(2000),
                lastDate: DateTime(2026),
              ).then(
                (value) {
                  if (value != null) {
                    onChange(value);
                  }
                },
              );
            },
            icon: Image.asset(
              IconsAssets.calendar,
              color: ColorManager.primary,
              height: AppSize.s20,
            ),
            label: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
              child: FittedBox(
                child: Text(
                  current.localFormat,
                  style: context.theme.outlinedButtonTheme.style?.textStyle
                      ?.resolve({})?.copyWith(fontSize: FontSize.s15),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmployeeListTile extends StatelessWidget {
  const _EmployeeListTile(
      {super.key, required this.employee, required this.onTap});
  final Employee employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: const RoundedRectangleBorder(),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
      leading: CircleAvatar(
        radius: AppSize.s25,
        backgroundImage: CachedNetworkImageProvider(employee.image),
      ),
      /* ---------------------------------- Title --------------------------------- */
      title: Text(employee.enName),
      /* ------------------------------- Sub- Title ------------------------------- */
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            SvgAssets.locationPin,
            height: AppSize.s20,
          ),
          AppSize.s5.width,
          Expanded(
            child: Text(
              (employee.branch?.name).orEmpty(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
      /* -------------------------------- Trailing -------------------------------- */
      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            employee.completedOrdersCount.toString(),
            style: context.textTheme.headlineSmall
                ?.copyWith(color: ColorManager.green),
          ),
          AppSize.s2.height,
          Text(
            AppStrings.orders.tr(),
            style: context.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
