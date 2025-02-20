import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

import '../../../../app/constants.dart';
import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart';
import '../cubit/branch_calendar_cubit.dart';
import '../cubit/branch_calendar_states.dart';

class BranchCalendarView extends StatelessWidget {
  const BranchCalendarView({super.key, required this.branch});
  final Branch? branch;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchCalendarCubit(
        branch,
        AppCubit.get(context),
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
              appBar: AppBar(
                leadingWidth: AppSize.s75,
                leading: context.canPop()
                    ? Padding(
                        padding: EdgeInsets.only(
                          left: AppPadding.p10,
                          right: AppPadding.p10,
                          bottom: AppPadding.p15,
                        ),
                        child: Constants.role == UserRole.COORDINATOR
                            ? IconButton(
                                onPressed: () => context.push(Routes.adminMain),
                                icon: Image.asset(
                                  IconsAssets.home,
                                  height: AppSize.s25,
                                  color: ColorManager.white,
                                ),
                              )
                            : BackButton(),
                      )
                    : null,
                actions: [
                  /* -------------------------------------------------------------------------- */
                  /*                           Period Button Buyilder                           */
                  /* -------------------------------------------------------------------------- */
                  PopupMenuButton<FilterPeriod>(
                    color: ColorManager.white,
                    child: Row(
                      children: [
                        Text(
                          cubit.periodFilter.localName,
                          style: context.textTheme.titleLarge,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppPadding.p10),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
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
                  SizedBox(width: AppSize.s20),
                  /* -------------------------------------------------------------------------- */
                  /*                               Refresh Button                               */
                  /* -------------------------------------------------------------------------- */
                  IconButton(
                    onPressed: () => cubit.initCalendar(context),
                    icon: Icon(Icons.refresh),
                  ),
                  SizedBox(width: AppSize.s10),
                ],
                /* -------------------------------------------------------------------------- */
                /*                                Title Builder                               */
                /* -------------------------------------------------------------------------- */
                /* -------------- Make It Selectable Based On the Client Needs -------------- */
                title: PopupMenuButton<Branch>(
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
                  onSelected: (value) => cubit.changeBranch(context, value),
                  itemBuilder: (context) => cubit.availableBranches
                      .map(
                        (item) => PopupMenuItem(
                          value: item,
                          child: Text(item.name),
                        ),
                      )
                      .toList(),
                ),
                titleTextStyle:
                    context.theme.appBarTheme.titleTextStyle?.copyWith(
                  color: ColorManager.white,
                ),
                toolbarHeight: AppSize.s70,
                backgroundColor: ColorManager.primary,
                /* -------------------------------------------------------------------------- */
                /*                               Add Reservation                              */
                /* -------------------------------------------------------------------------- */
                bottom: Constants.role == UserRole.ACCOUNTANT
                    ? null
                    : PreferredSize(
                        preferredSize: Size.fromHeight(AppSize.s45),
                        child: Container(
                          width: double.infinity,
                          color: ColorManager.white,
                          child: TextButton.icon(
                            onPressed: () => context.push(
                              Routes.addReservation,
                              extra: [
                                cubit.branch,
                                (_) {},
                              ],
                            ).then((_) => cubit.initCalendar(context)),
                            label: Text(AppStrings.addReservation.tr()),
                            icon: const Icon(CupertinoIcons.plus),
                          ),
                        ),
                      ),
              ),
              body: switch (cubit.periodFilter) {
                FilterPeriod.daily => _DailyBuilder(),
                FilterPeriod.weekly => _WeeklyBuilder(),
                FilterPeriod.monthly => _MonthlyBuilder(),
              }),
        );
      },
    );
  }
}

//      ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
//      ┃                      Daily Builder                      ┃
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
//      ┃                      Monthly Builder                     ┃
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
                hideDaysNotInMonth:
                    true, // Ensure this is true to hide the out-of-month days
                headerBuilder: (date) => GestureDetector(
                  onTap: () {
                    showMonthPicker(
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
                    padding:
                        const EdgeInsets.symmetric(vertical: AppPadding.p20),
                    child: Center(
                      child: Text(
                        "${cubit.dateFilter.$1.localFormat} -> ${cubit.dateFilter.$2.localFormat}",
                        style: context.textTheme.titleLarge
                            ?.copyWith(color: ColorManager.white),
                      ),
                    ),
                  ),
                ),
                onEventTap: (event, date) {
                  if (event.event != null) {
                    cubit.openOrderDetails(context, event.event as String);
                  }
                },
                onCellTap: cubit.branch == null
                    ? null
                    : (events, date) async {
                        await cubit.onChangeDate(context, date);
                        await cubit.changePeriodFilter(
                          context,
                          FilterPeriod.daily,
                        );
                      },
                controller: cubit.calendarEventsController,
                onPageChange: (date, index) =>
                    cubit.onChangeDate(context, date),
                headerStyle: const HeaderStyle(
                  decoration:
                      BoxDecoration(color: ColorManager.backgroundColor),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
