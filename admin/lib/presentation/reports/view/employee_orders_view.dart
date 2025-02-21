import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/reservation_item_builder.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../cubit/app_cubit.dart';
import '../../resources/color_manager.dart';
import '../cubit/report_cubit.dart';
import '../cubit/report_states.dart';

class EmployeeOrdersView extends StatelessWidget {
  const EmployeeOrdersView({super.key, required this.empId});

  final String empId;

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
      )..getOrdersByEmployee(
          empId,
        ),
      child: _ReportViewViewBuilder(
        empId: empId,
      ),
    );
  }
}

class _ReportViewViewBuilder extends StatelessWidget {
  const _ReportViewViewBuilder({super.key, required this.empId});
  final String empId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportCubit, ReportStates>(
      builder: (context, state) {
        final cubit = ReportCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            backgroundColor: ColorManager.primary,
            title: Text(
              AppStrings.orders.tr(),
            ),
            titleTextStyle: context.theme.appBarTheme.titleTextStyle?.copyWith(
              color: ColorManager.white,
            ),
            toolbarHeight: AppSize.s70,
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => {
              cubit.getOrdersByEmployee(empId),
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: AppSize.s10.height),
                /* -------------------------------------------------------------------------- */
                /*                             Reservation Orders                             */
                /* -------------------------------------------------------------------------- */

                SliverToBoxAdapter(child: AppSize.s10.height),
                if (cubit.availableOrders.isEmpty && !cubit.loadingOrders) ...[
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        AppStrings.noOrders.tr(),
                        style: context.textTheme.labelMedium,
                      ),
                    ),
                  ),
                ],
                /* -------------------------------------------------------------------------- */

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
                            ? cubit.availableOrders.length + 4
                            : cubit.availableOrders.length, (index) {
                      if (index > cubit.availableOrders.length - 1) {
                        return ShimmerHelpers.listTileLoading();
                      }
                      /* ------------------------------ View Builder ------------------------------ */
                      return ReservationOrderListTime(
                        reservation: cubit.availableOrders[index],
                        onTap: () {
                          context.push(
                            Routes.orderDetails,
                            extra: cubit.availableOrders[index],
                          );
                        },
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
