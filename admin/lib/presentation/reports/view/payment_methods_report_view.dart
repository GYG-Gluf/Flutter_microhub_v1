import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/reservation_item_builder.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ionicons/ionicons.dart';

import '../../cubit/app_cubit.dart';
import '../../resources/color_manager.dart';
import '../cubit/report_cubit.dart';
import '../cubit/report_states.dart';

class PaymentMethodsReportView extends StatelessWidget {
  const PaymentMethodsReportView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReportCubit(
        AppCubit.get(context),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
      )..getBranches(context, 1),
      child: _PaymentMethodsReportViewBuilder(),
    );
  }
}

class _PaymentMethodsReportViewBuilder extends StatelessWidget {
  const _PaymentMethodsReportViewBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportCubit, ReportStates>(
      builder: (context, state) {
        final cubit = ReportCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            backgroundColor: ColorManager.primary,
            title: Row(
              children: [
                PopupMenuButton<Branch>(
                  color: ColorManager.white,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        (cubit.branch?.name).orEmpty(),
                        style: context.textTheme.titleLarge?.copyWith(
                          fontFamily: FontConstants.cairo,
                          color: ColorManager.white,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p10),
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorManager.white,
                        ),
                      ),
                    ],
                  ),
                  onSelected: (value) => cubit.changeBranch(context,1,b: value),
                  itemBuilder: (context) => cubit.availableBranches
                      .map(
                        (item) => PopupMenuItem(
                          value: item,
                          child: Text(item.name),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
            titleTextStyle: context.theme.appBarTheme.titleTextStyle?.copyWith(
              color: ColorManager.white,
            ),
            actions: [
              if (Constants.role == UserRole.SUPERADMIN)
                PopupMenuButton<String>(
                  color: ColorManager.white,
                  surfaceTintColor: ColorManager.white,
                  onSelected: (value) {
                    if (value == 'excel') {
                      cubit.getPaymentGetawayReportExcel(context, false);
                    } else if (value == 'pdf') {
                      cubit.getPaymentGetawayReportExcel(context, true);
                    }
                  },
                  icon: Icon(Icons.description, color: Colors.white),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'excel',
                      child: Row(
                        children: [
                          Icon(Icons.table_chart, color: Colors.green),
                          SizedBox(width: 8),
                          Text('Export to Excel'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'pdf',
                      child: Row(
                        children: [
                          Icon(Icons.picture_as_pdf, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Export to PDF'),
                        ],
                      ),
                    ),
                  ],
                ),
              SizedBox(width: AppSize.s10),
            ],
            toolbarHeight: AppSize.s70,
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => {
              cubit.getPaymentGetawayReport(),
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: AppSize.s10.height),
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
                              onChange: (value) =>
                                  cubit.updateStartDate(value, 1),
                            ),
                          ),
                          AppSize.s20.width,
                          Expanded(
                            child: DateButtonPicker(
                              title: AppStrings.to.tr(),
                              current: cubit.toDate,
                              onChange: (value) =>
                                  cubit.updateEndDate(value, 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                /* -------------------------------------------------------------------------- */
                /*                                 Search Filter                              */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: TextField(
                      onChanged: cubit.onPaymentReportTextSearch,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Ionicons.search_outline),
                        labelText: AppStrings.search.tr(),
                        hintText: AppStrings.searchHere.tr(),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),

                /* -------------------------------------------------------------------------- */
                /*                             Reservation Orders                             */
                /* -------------------------------------------------------------------------- */

                SliverToBoxAdapter(child: AppSize.s10.height),
                if (cubit.availablePaymentGetaway.isEmpty &&
                    !cubit.loadingPaymentGetaway) ...[
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        AppStrings.noPaymentTypes.tr(),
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
                    childAspectRatio: 4.2.spMax,
                    children: List.generate(
                        cubit.loadingPaymentGetaway
                            ? cubit.availablePaymentGetaway.length + 4
                            : cubit.availablePaymentGetaway.length, (index) {
                      if (index > cubit.availablePaymentGetaway.length - 1) {
                        return ShimmerHelpers.listTileLoading();
                      }
                      /* ------------------------------ View Builder ------------------------------ */
                      return PaymentMethodReportListTime(
                        paymentGetawayReport:
                            cubit.availablePaymentGetaway[index],
                        onTap: () {},
                      );
                    }),
                  ),
                ),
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
