import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart'; // ignore: unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';

// استدعاء مكتبات الفخامة (جوجل كليندر والهجري)
import 'package:hijri/hijri_calendar.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart'; // ignore: unused_import
import '../cubit/branch_calendar_cubit.dart';
import '../cubit/branch_calendar_states.dart';

class BranchCalendarView extends StatelessWidget {
  const BranchCalendarView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchCalendarCubit(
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

  /* -------------------------------------------------------------------------- */
  /* تسمية الفترة الحالية (شهر / أسبوع / يوم) لشريط التنقل                      */
  /* -------------------------------------------------------------------------- */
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
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /* App Bar                                  */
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
              /* -------------------------------------------------------------------------- */
              /* Refresh Button                               */
              /* -------------------------------------------------------------------------- */
              IconButton(
                onPressed: () => cubit.initCalendar(context),
                icon: const Icon(Icons.refresh),
              ),
              const SizedBox(width: AppSize.s10),
            ],
            title: GestureDetector(
              onTap: cubit.myBranch == null
                  ? null
                  : () => context.push(Routes.branchDetails,
                      extra: cubit.myBranch),
              child: Text(
                (cubit.myBranch?.name).orEmpty(),
                style: context.textTheme.titleLarge?.copyWith(
                  fontFamily: FontConstants.cairo,
                  color: ColorManager.white,
                ),
              ),
            ),
            titleTextStyle:
                context.theme.appBarTheme.titleTextStyle?.copyWith(
              color: ColorManager.white,
            ),
            toolbarHeight: AppSize.s70,
            backgroundColor: ColorManager.primary,
            bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(AppSize.s45),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /* ------------ تابات يومي / أسبوعي / شهري (Google Calendar Style) ------------ */
                        Container(
                          height: AppSize.s45,
                          color: ColorManager.white,
                          child: Row(
                            children: FilterPeriod.values.map((period) {
                              final isSelected = cubit.periodFilter == period;
                              return Expanded(
                                child: InkWell(
                                  onTap: () => cubit.changePeriodFilter(context, period),
                                  child: Container(
                                    height: AppSize.s45,
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: isSelected ? ColorManager.primary : Colors.transparent,
                                          width: 2.5,
                                        ),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        period.localName,
                                        style: TextStyle(
                                          color: isSelected ? ColorManager.primary : Colors.grey.shade600,
                                          fontFamily: FontConstants.cairo,
                                          fontSize: 14,
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),

          /* -------------------------------------------------------------------------- */
          /* FAB لإضافة الحجز                                                        */
          /* -------------------------------------------------------------------------- */
          /* Body Builder + FAB Stack                                                   */
          /* -------------------------------------------------------------------------- */
          body: Stack(
            children: [
              /* ── رأس التنقل البرتقالي + الكليندر ── */
              Column(
                children: [
                  /* رأس برتقالي: سهمين (Google Calendar style) + التاريخ الميلادي والهجري */
                  Container(
                    height: AppSize.s55,
                    color: ColorManager.primary,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => cubit.goToNextPeriod(context),
                          borderRadius: BorderRadius.circular(20),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(Icons.chevron_right, color: Colors.white, size: 22),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _periodLabel(cubit, context),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: FontConstants.cairo,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                _hijriPeriodLabel(cubit.currentDate),
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontFamily: FontConstants.cairo,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => cubit.goToPreviousPeriod(context),
                          borderRadius: BorderRadius.circular(20),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(Icons.chevron_left, color: Colors.white, size: 22),
                          ),
                        ),
                      ],
                    ),
                  ),
                  /* الكليندر */
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: cubit.myBranch != null
                            ? kBottomNavigationBarHeight + AppSize.s20
                            : 0,
                      ),
                      child: RefreshIndicator(
                        onRefresh: () async => cubit.initCalendar(context),
                        child: SfCalendar(
              controller: cubit.syncfusionController,
              view: cubit.getSyncfusionView(cubit.periodFilter),
              firstDayOfWeek: 6, // بداية الأسبوع السبت
              initialDisplayDate: cubit.currentDate,
              dataSource: MeetingDataSource(cubit.appointmentsList),
              headerHeight: 0,
              showNavigationArrow: false,

              /* ----------------- إعدادات العرض اليومي والأسبوعي ----------------- */
              timeSlotViewSettings: TimeSlotViewSettings(
                startHour: 8,
                endHour: 24,
                timeIntervalHeight: 65,
                timeFormat: 'h:mm a',
                dayFormat: 'EEE',
                timeTextStyle: TextStyle(
                  fontSize: 12,
                  fontFamily: FontConstants.cairo,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),

              /* ----------------- إعدادات العرض الشهري (التصميم الفخم) ----------------- */
              monthViewSettings: const MonthViewSettings(
                appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
                showAgenda: false,
                showTrailingAndLeadingDates: false,
                dayFormat: 'EEE',
                monthCellStyle: MonthCellStyle(
                  textStyle: TextStyle(
                    fontSize: 12,
                    fontFamily: FontConstants.cairo,
                  ),
                ),
              ),

              /* ----------------- رسم المربع (ميلادي وهجري + شريط الحجوزات) ----------------- */
              monthCellBuilder: (BuildContext context, MonthCellDetails details) {
                final DateTime date = details.date;
                final HijriCalendar hijriDate = HijriCalendar.fromDate(date);
                final bool isToday = date.year == DateTime.now().year &&
                    date.month == DateTime.now().month &&
                    date.day == DateTime.now().day;
                final bool isCurrentMonth = details.visibleDates.contains(date);
                final List<dynamic> apts = details.appointments;
                const int maxBars = 2;

                return Container(
                  decoration: BoxDecoration(
                    color: isToday
                        ? ColorManager.lightPrimary.withOpacity(0.08)
                        : Colors.white,
                    border: Border.all(color: Colors.grey.shade200, width: 0.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /* ── رقم اليوم الميلادي والهجري ── */
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            isToday
                                ? CircleAvatar(
                                    radius: 10,
                                    backgroundColor: ColorManager.primary,
                                    child: Text(
                                      '${date.day}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontFamily: FontConstants.cairo,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                : Text(
                                    '${date.day}م',
                                    style: TextStyle(
                                      fontSize: 12,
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
                                fontSize: 9,
                                fontFamily: FontConstants.cairo,
                                color: isToday
                                    ? ColorManager.primary
                                    : Colors.blueGrey.shade400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      /* ── شريط الحجوزات (أول 2) ── */
                      ...apts.take(maxBars).map((apt) {
                        final ap = apt as Appointment;
                        return Container(
                          height: 14,
                          margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: ap.color,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            ap.subject,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontFamily: FontConstants.cairo,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }),
                      /* ── "+N أكثر" إذا في حجوزات إضافية ── */
                      if (apts.length > maxBars)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Text(
                            '+${apts.length - maxBars} أكثر',
                            style: TextStyle(
                              fontSize: 9,
                              fontFamily: FontConstants.cairo,
                              color: ColorManager.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },

              /* ----------------- رسم الحجز (نفس شكل AppSheet الدائري الملون) ----------------- */
              appointmentBuilder: (context, calendarAppointmentDetails) {
                final Appointment appointment = calendarAppointmentDetails.appointments.first;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: appointment.color,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 1,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Text(
                    appointment.subject,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontConstants.cairo,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },

              /* ----------------- تنقل بالسحب (swipe) بين الفترات ----------------- */
              onViewChanged: (ViewChangedDetails details) {
                if (details.visibleDates.isEmpty) return;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!context.mounted) return;
                  final mid = details.visibleDates[details.visibleDates.length ~/ 2];
                  cubit.handleViewChanged(context, mid);
                });
              },

              /* ----------------- التفاعلات والضغطات ----------------- */
              onTap: (CalendarTapDetails details) {
                if (details.targetElement == CalendarElement.appointment) {
                  final Appointment appointment = details.appointments!.first;
                  if (appointment.id != null) {
                    cubit.openOrderDetails(context, appointment.id.toString());
                  }
                } else if (details.targetElement == CalendarElement.calendarCell) {
                  if (cubit.myBranch != null &&
                      cubit.periodFilter == FilterPeriod.monthly) {
                    cubit.onChangeDate(context, details.date!, updateCalendar: false);
                    cubit.changePeriodFilter(context, FilterPeriod.daily);
                  }
                }
              },
                        ),
                      ),       // close RefreshIndicator
                    ),         // close Padding
                  ),           // close Expanded
                ],             // close Column children
              ),               // close Column
              /* ── زرار الإضافة FAB برتقالي ── */
              if (cubit.myBranch != null)
                Positioned(
                  bottom: kBottomNavigationBarHeight + 16,
                  right: 16,
                  child: FloatingActionButton(
                    onPressed: () => context.push(
                      Routes.addReservation,
                      extra: [cubit.myBranch, (reservation) => {}, cubit.currentDate],
                    ).then((_) {
                      if (context.mounted) cubit.initCalendar(context);
                    }),
                    backgroundColor: ColorManager.primary,
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
            ],       // close Stack children
          ),         // close Stack
        );
      },
    );
  }
}

/* -------------------------------------------------------------------------- */
/* مصدر البيانات لمكتبة Syncfusion                                            */
/* -------------------------------------------------------------------------- */
class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Appointment> source) {
    appointments = source;
  }
}