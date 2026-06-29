import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart'; // ignore: unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../../app/constants.dart';
import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart'; // ignore: unused_import
import '../cubit/branch_calendar_cubit.dart';
import '../cubit/branch_calendar_states.dart';

class BranchCalendarView extends StatelessWidget {
  const BranchCalendarView({super.key, required this.branch});
  final Branch? branch;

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
  const _BranchCalendarViewBuilder();

  String _periodLabel(BranchCalendarCubit cubit, BuildContext context) {
    const arabicMonths = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    const englishMonths = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final months = context.locale.languageCode == 'ar' ? arabicMonths : englishMonths;
    final date = cubit.currentDate;
    switch (cubit.periodFilter) {
      case FilterPeriod.monthly:
        return '${months[date.month - 1]} ${date.year}';
      case FilterPeriod.daily:
        return date.localFormat;
      case FilterPeriod.weekly:
        final (from, to) = date.firstAndLastDayOfWeek;
        return '${from.day} - ${to.day} ${months[date.month - 1]} ${date.year}';
    }
  }

  String _hijriPeriodLabel(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    const hijriMonths = [
      'محرم', 'صفر', 'ربيع الأول', 'ربيع الثاني',
      'جمادى الأولى', 'جمادى الثانية', 'رجب', 'شعبان',
      'رمضان', 'شوال', 'ذو القعدة', 'ذو الحجة'
    ];
    return '${hijriMonths[hijri.hMonth - 1]} ${hijri.hYear}هـ';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchCalendarCubit, BranchCalendarStates>(
      builder: (context, state) {
        final cubit = BranchCalendarCubit.get(context);
        final isRtl = context.locale.languageCode == 'ar';

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leadingWidth: 170,
            leading: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: GestureDetector(
                  onTap: cubit.periodFilter != FilterPeriod.monthly
                      ? () => cubit.changePeriodFilter(context, FilterPeriod.monthly)
                      : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          (cubit.branch?.name).orEmpty(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: FontConstants.cairo,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right, color: Colors.white, size: 20),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => cubit.initCalendar(context),
                icon: const Icon(Icons.refresh, color: Colors.white),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              ),
              ...FilterPeriod.values.map((period) {
                final isSelected = cubit.periodFilter == period;
                return GestureDetector(
                  onTap: () => cubit.changePeriodFilter(context, period),
                  child: Container(
                    height: AppSize.s50,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      period.localName,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.white60,
                        fontFamily: FontConstants.cairo,
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(width: 8),
            ],
            toolbarHeight: AppSize.s50,
            backgroundColor: ColorManager.primary,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Container(
                color: ColorManager.white,
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorManager.primary, width: 1.5),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () => isRtl
                            ? cubit.syncfusionController.forward!()
                            : cubit.syncfusionController.backward!(),
                        child: const Icon(Icons.chevron_left, color: ColorManager.primary, size: 22),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _periodLabel(cubit, context),
                          style: TextStyle(
                            color: ColorManager.primary,
                            fontSize: 14,
                            fontFamily: FontConstants.cairo,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (cubit.periodFilter == FilterPeriod.monthly)
                          Text(
                            _hijriPeriodLabel(cubit.currentDate),
                            style: TextStyle(
                              color: ColorManager.primary.withOpacity(0.7),
                              fontSize: 11,
                              fontFamily: FontConstants.cairo,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorManager.primary, width: 1.5),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () => isRtl
                            ? cubit.syncfusionController.backward!()
                            : cubit.syncfusionController.forward!(),
                        child: const Icon(Icons.chevron_right, color: ColorManager.primary, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  // Branch tabs
                  Container(
                    color: ColorManager.primary,
                    child: SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: cubit.availableBranches.length,
                        itemBuilder: (ctx, idx) {
                          final b = cubit.availableBranches[idx];
                          final isSelected = cubit.branch?.id == b.id;
                          return GestureDetector(
                            onTap: () => cubit.changeBranch(context, b),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isSelected ? Colors.white : Colors.transparent,
                                    width: 2.5,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  b.name,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                                    fontFamily: FontConstants.cairo,
                                    fontSize: 13,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: Constants.role != UserRole.ACCOUNTANT
                            ? kBottomNavigationBarHeight + AppSize.s20
                            : 0,
                      ),
                      child: LayoutBuilder(
                        builder: (ctx, constraints) => RefreshIndicator(
                          onRefresh: () async => cubit.initCalendar(context),
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: SizedBox(
                              height: constraints.maxHeight,
                              child: SfCalendar(
                          controller: cubit.syncfusionController,
                          view: cubit.getSyncfusionView(cubit.periodFilter),
                          firstDayOfWeek: 6,
                          initialDisplayDate: cubit.currentDate,
                          dataSource: MeetingDataSource(cubit.appointmentsList),
                          headerHeight: 0,
                          showNavigationArrow: false,
                          timeSlotViewSettings: TimeSlotViewSettings(
                            startHour: 8,
                            endHour: 24,
                            timeIntervalHeight: 60,
                            timeFormat: 'h:mm a',
                            dayFormat: 'EEE',
                            timeTextStyle: TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstants.cairo,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          monthViewSettings: const MonthViewSettings(
                            appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
                            showAgenda: false,
                            showTrailingAndLeadingDates: true,
                            dayFormat: 'EEE',
                            monthCellStyle: MonthCellStyle(
                              textStyle: TextStyle(
                                  fontSize: 12, fontFamily: FontConstants.cairo),
                            ),
                          ),
                          monthCellBuilder: (BuildContext context, MonthCellDetails details) {
                            final DateTime date = details.date;
                            final HijriCalendar hijriDate = HijriCalendar.fromDate(date);
                            final bool isToday = date.year == DateTime.now().year &&
                                date.month == DateTime.now().month &&
                                date.day == DateTime.now().day;
                            final visibleMiddle =
                                details.visibleDates[details.visibleDates.length ~/ 2];
                            final bool isCurrentMonth = date.month == visibleMiddle.month &&
                                date.year == visibleMiddle.year;
                            // Cast through dynamic: JS runtime can pass null even though Dart type is non-nullable
                            final List<dynamic> apts =
                                ((details as dynamic).appointments as List<dynamic>?) ?? [];
                            const int maxBars = 5;

                            return Container(
                              decoration: BoxDecoration(
                                color: isToday
                                    ? ColorManager.lightPrimary.withOpacity(0.08)
                                    : Colors.white,
                                border: Border.all(color: Colors.grey.shade200, width: 0.5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        isToday
                                            ? CircleAvatar(
                                                radius: 8,
                                                backgroundColor: ColorManager.primary,
                                                child: Text(
                                                  '${date.day}',
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8,
                                                    fontFamily: FontConstants.cairo,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                '${date.day}م',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontFamily: FontConstants.cairo,
                                                  fontWeight: FontWeight.w600,
                                                  color: isCurrentMonth
                                                      ? Colors.black87
                                                      : Colors.grey.shade400,
                                                ),
                                              ),
                                        Text(
                                          '${hijriDate.hDay}هـ',
                                          style: TextStyle(
                                            fontSize: 8,
                                            fontFamily: FontConstants.cairo,
                                            color: isToday
                                                ? ColorManager.primary
                                                : isCurrentMonth
                                                    ? Colors.blueGrey.shade400
                                                    : Colors.grey.shade300,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ...apts.take(maxBars).map((apt) {
                                    if (apt == null) return const SizedBox.shrink();
                                    final ap = apt as Appointment;
                                    return Container(
                                      height: 15,
                                      alignment: Alignment.centerRight,
                                      margin: const EdgeInsets.only(left: 1, right: 1, bottom: 1),
                                      padding: const EdgeInsets.symmetric(horizontal: 3),
                                      decoration: BoxDecoration(
                                        color: isCurrentMonth
                                            ? ap.color
                                            : ap.color.withOpacity(0.35),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      child: Text(
                                        ap.subject,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                          height: 1.0,
                                          fontFamily: FontConstants.cairo,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    );
                                  }),
                                  if (apts.length > maxBars)
                                    Container(
                                      height: 14,
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(left: 1, right: 1, bottom: 1),
                                      decoration: const BoxDecoration(
                                        color: Colors.black87,
                                        borderRadius: BorderRadius.all(Radius.circular(2)),
                                      ),
                                      child: Text(
                                        '+${apts.length - maxBars} more',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontFamily: FontConstants.cairo,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                          appointmentBuilder: (context, calendarAppointmentDetails) {
                            if (cubit.periodFilter == FilterPeriod.monthly) {
                              return const SizedBox.shrink();
                            }
                            // Same dynamic cast as monthCellBuilder — Syncfusion JS can pass null
                            final List<dynamic>? rawApts =
                                (calendarAppointmentDetails as dynamic).appointments as List<dynamic>?;
                            if (rawApts == null || rawApts.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            final dynamic rawApt = rawApts.first;
                            if (rawApt == null || rawApt is! Appointment) {
                              return const SizedBox.shrink();
                            }
                            final Appointment apt = rawApt;
                            final String colorCode = apt.notes ?? '';
                            Color? dotColor;
                            if (colorCode.isNotEmpty) {
                              try {
                                dotColor = Color(int.parse('FF${colorCode.replaceAll('#', '')}', radix: 16));
                              } catch (_) {}
                            }
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: apt.color,
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  if (dotColor != null) ...[
                                    Container(
                                      width: 9,
                                      height: 9,
                                      decoration: BoxDecoration(
                                        color: dotColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.white, width: 1.5),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Expanded(
                                    child: Text(
                                      apt.subject,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: FontConstants.cairo,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          onViewChanged: (ViewChangedDetails details) {
                            if (details.visibleDates.isEmpty) return;
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (!context.mounted) return;
                              final mid = details.visibleDates[details.visibleDates.length ~/ 2];
                              cubit.handleViewChanged(context, mid);
                            });
                          },
                          onTap: (CalendarTapDetails details) {
                            if (details.targetElement == CalendarElement.appointment) {
                              if (cubit.periodFilter == FilterPeriod.monthly) {
                                if (cubit.branch != null && details.date != null) {
                                  cubit.onChangeDate(context, details.date!);
                                  cubit.changePeriodFilter(context, FilterPeriod.daily);
                                }
                              } else {
                                final apts = (details as dynamic).appointments as List<dynamic>?;
                                if (apts == null || apts.isEmpty) return;
                                final appointment = apts.first as Appointment;
                                if (appointment.id != null) {
                                  cubit.openOrderDetails(context, appointment.id.toString());
                                }
                              }
                            } else if (details.targetElement == CalendarElement.calendarCell) {
                              if (cubit.branch != null && cubit.periodFilter == FilterPeriod.monthly) {
                                cubit.onChangeDate(context, details.date!);
                                cubit.changePeriodFilter(context, FilterPeriod.daily);
                              }
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
                ],
              ),
              if (Constants.role != UserRole.ACCOUNTANT)
                Positioned(
                  bottom: kBottomNavigationBarHeight + 16,
                  right: 16,
                  child: FloatingActionButton(
                    onPressed: () => context.push(
                      Routes.addReservation,
                      extra: [cubit.branch, () {}, cubit.currentDate],
                    ).then((_) {
                      if (context.mounted) cubit.initCalendar(context);
                    }),
                    backgroundColor: ColorManager.primary,
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Appointment> source) {
    appointments = source;
  }
}
