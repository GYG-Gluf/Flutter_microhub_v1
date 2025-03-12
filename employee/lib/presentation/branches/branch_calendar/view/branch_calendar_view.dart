import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart';
import '../cubit/branch_calendar_cubit.dart';
import '../cubit/branch_calendar_states.dart';

DateTime get _now => DateTime.now();

class BranchCalendarView extends StatelessWidget {
  const BranchCalendarView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchCalendarCubit(
        instance(),
        instance(),
        instance(),
      )..getBranches(context),
      child: const _BranchCalendarViewBuilder(),
    );
  }
}

class _BranchCalendarViewBuilder extends StatelessWidget {
  const _BranchCalendarViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchCalendarCubit, BranchCalendarStates>(
      builder: (context, state) {
        final cubit = BranchCalendarCubit.get(context);
        return CalendarControllerProvider(
          controller: cubit.calendarEventsController,
          child: Scaffold(
            /* -------------------------------------------------------------------------- */
            /*                                   App Bar                                  */
            /* -------------------------------------------------------------------------- */
            appBar: AppBar(
              leadingWidth: AppSize.s75,
              leading: cubit.periodFilter == FilterPeriod.monthly
                  ? null
                  : BackButton(
                      onPressed: () =>
                          cubit.periodFilter == FilterPeriod.daily ||
                                  cubit.periodFilter == FilterPeriod.weekly
                              ? cubit.changePeriodFilter(
                                  context, FilterPeriod.monthly)
                              : context.pop()),
              actions: [
                PopupMenuButton<FilterPeriod>(
                  color: ColorManager.white,
                  child: Row(
                    children: [
                      Text(
                        cubit.periodFilter.localName,
                        style: context.textTheme.titleLarge,
                      ),
                      const SizedBox(width: AppSize.s10),
                      const Icon(Icons.keyboard_arrow_down_rounded),
                      const SizedBox(width: AppSize.s10),
                    ],
                  ),
                  onSelected: (value) =>
                      cubit.changePeriodFilter(context, value),
                  itemBuilder: (context) => FilterPeriod.values
                      .map(
                        (item) => PopupMenuItem(
                          value: item,
                          child: Text(item.localName),
                        ),
                      )
                      .toList(),
                ),
              ],
              title: GestureDetector(
                onTap: cubit.myBranch == null
                    ? null
                    : () => context.push(Routes.branchDetails,
                        extra: cubit.myBranch),
                child: Text(
                  (cubit.myBranch?.name).orEmpty(),
                ),
              ),
              titleTextStyle:
                  context.theme.appBarTheme.titleTextStyle?.copyWith(
                color: ColorManager.white,
              ),
              toolbarHeight: AppSize.s70,
              backgroundColor: ColorManager.primary,
              bottom: cubit.myBranch == null
                  ? null
                  : PreferredSize(
                      preferredSize: Size.fromHeight(AppSize.s45),
                      child: Container(
                        color: ColorManager.white,
                        // padding: EdgeInsets.symmetric(vertical: AppPadding.p20),
                        width: double.infinity,
                        child: TextButton.icon(
                          onPressed: () => context.push(
                            Routes.addReservation,
                            extra: [
                              cubit.myBranch,
                              (resrvation) => {},
                              cubit.currentDate,
                            ],
                          ).then((_) => cubit.initCalendar(context)),
                          label: Text(AppStrings.addReservation.tr()),
                          icon: const Icon(CupertinoIcons.plus),
                        ),
                      ),
                    ),
            ),

            /* -------------------------------------------------------------------------- */
            /*                                Body Builder                                */
            /* -------------------------------------------------------------------------- */
            body: switch (cubit.periodFilter) {
              FilterPeriod.daily => const _DailyBuilder(),
              FilterPeriod.weekly => const _WeeklyBuilder(),
              FilterPeriod.monthly => const _MonthlyBuilder(),
            },
          ),
        );
      },
    );
  }
}

//      ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
//      ┃                      Daily Builder                       ┃
//      ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class _DailyBuilder extends StatelessWidget {
  const _DailyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchCalendarCubit, BranchCalendarStates>(
        builder: (context, state) {
      final cubit = BranchCalendarCubit.get(context);
      return RefreshIndicator(
        onRefresh: () async => cubit.initCalendar(context),
        child: SingleChildScrollView(
          // Ensures scrollability for RefreshIndicator
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: DayView(
              initialDay: cubit.currentDate,
              startHour: 8,
              heightPerMinute: 3.5,
              showHalfHours: true,
              /* ------------------------------ On Open Order ----------------------------- */
              onEventTap: (event, date) {
                if (event.isNotEmpty) {
                  cubit.openOrderDetails(context, event.first.event as String);
                }
              },
              controller: cubit.calendarEventsController,
              onPageChange: (date, index) => cubit.onChangeDate(context, date),
              headerStyle: const HeaderStyle(
                leftIconConfig: null,
                decoration: BoxDecoration(color: ColorManager.backgroundColor),
              ),
            ),
          ),
        ),
      );
    });
  }
}

//      ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
//      ┃                      Weekly Builder                      ┃
//      ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class _WeeklyBuilder extends StatelessWidget {
  const _WeeklyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchCalendarCubit, BranchCalendarStates>(
        builder: (context, state) {
      final cubit = BranchCalendarCubit.get(context);
      return RefreshIndicator(
        onRefresh: () async => cubit.initCalendar(context),
        child: SingleChildScrollView(
          // Ensures scrollability for RefreshIndicator
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: WeekView(
              showLiveTimeLineInAllDays: true,
              startDay: WeekDays.saturday,
              startHour: 8,
              heightPerMinute: 5,
              showHalfHours: true,
              /* ------------------------------ On Open Order ----------------------------- */
              onEventTap: (event, date) {
                if (event.isNotEmpty) {
                  cubit.openOrderDetails(context, event.first.event as String);
                }
              },
              controller: cubit.calendarEventsController,
              onDateTap: (date) {
                cubit.changePeriodFilter(
                  context,
                  FilterPeriod.daily,
                  updateCalendar: false,
                );
                cubit.onChangeDate(
                  context,
                  date.subtract(const Duration(days: 1)),
                  updateCalendar: false,
                );
                cubit.initCalendar(context);
              },
              onPageChange: (date, index) => cubit.onChangeDate(context, date),
              headerStyle: const HeaderStyle(
                decoration: BoxDecoration(color: ColorManager.backgroundColor),
              ),
            ),
          ),
        ),
      );
    });
  }
}

//      ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
//      ┃                     monthly Builder                      ┃
//      ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
class _MonthlyBuilder extends StatelessWidget {
  const _MonthlyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchCalendarCubit, BranchCalendarStates>(
        builder: (context, state) {
      final cubit = BranchCalendarCubit.get(context);
      return RefreshIndicator(
        onRefresh: () async => cubit.initCalendar(context),
        child: SingleChildScrollView(
          // Ensures scrollability for RefreshIndicator
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: MonthView(
              hideDaysNotInMonth: true,
              headerBuilder: (date) => GestureDetector(
                onTap: () {
                  showDatePicker(
                    context: context,
                    initialDate: cubit.currentDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(3000),
                  ).then((date) {
                    if (date != null) {
                      cubit.onChangeDate(context, date);
                    }
                  });
                },
                child: Container(
                  color: ColorManager.primary,
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.p20),
                  child: Center(
                    child: Text(
                      "${cubit.currentDate.localFormat} -> ${cubit.nextDate.localFormat}",
                      style: context.textTheme.titleLarge
                          ?.copyWith(color: ColorManager.white),
                    ),
                  ),
                ),
              ),

              onCellTap: (events, date) async {
                await cubit.onChangeDate(context, date).then(
                      (_) => cubit.changePeriodFilter(
                        context,
                        FilterPeriod.daily,
                      ),
                    );
              },
              /* ------------------------------ On OPen Order ----------------------------- */
              onEventTap: (event, date) {
                if (event.event != null) {
                  cubit.openOrderDetails(context, event.event as String);
                }
              },
              // on
              controller: cubit.calendarEventsController,
              onPageChange: (date, index) => cubit.onChangeDate(context, date),
              headerStyle: const HeaderStyle(
                decoration: BoxDecoration(color: ColorManager.backgroundColor),
              ),
            ),
          ),
        ),
      );
    });
  }
}
