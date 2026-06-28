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
// استدعاء المكتبات الجديدة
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

  /* -------------------------------------------------------------------------- */
  /* دالة مساعدة لتحويل نوع الفلتر للنوع اللي بتفهمه مكتبة Syncfusion             */
  /* -------------------------------------------------------------------------- */
  CalendarView _getCalendarView(FilterPeriod period) {
    switch (period) {
      case FilterPeriod.daily:
        return CalendarView.day;
      case FilterPeriod.weekly:
        return CalendarView.week;
      case FilterPeriod.monthly:
        return CalendarView.month;
    }
  }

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

  /* -------------------------------------------------------------------------- */
  /* الشهر الهجري للـ header (مثال: شعبان 1447هـ)                              */
  /* -------------------------------------------------------------------------- */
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
          appBar: AppBar(
            leadingWidth: AppSize.s75,
            leading: cubit.periodFilter == FilterPeriod.monthly
                ? null
                : BackButton(
                    onPressed: () => cubit.periodFilter == FilterPeriod.daily ||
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
            title: Text(
              (cubit.branch?.name).orEmpty(),
              style: context.textTheme.titleLarge?.copyWith(
                fontFamily: FontConstants.cairo,
                color: ColorManager.white,
              ),
            ),
            titleTextStyle:
                context.theme.appBarTheme.titleTextStyle?.copyWith(
              color: ColorManager.white,
            ),
            toolbarHeight: AppSize.s70,
            backgroundColor: ColorManager.primary,
            bottom: PreferredSize(
                    preferredSize: Size.fromHeight(AppSize.s45 * 2),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /* ------------ تابات الفروع القابلة للتمرير (Google Calendar Style) ------------ */
                        Container(
                          height: AppSize.s45,
                          color: ColorManager.white,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: cubit.availableBranches.length,
                            itemBuilder: (context, index) {
                              final branch = cubit.availableBranches[index];
                              final isSelected = cubit.branch?.id == branch.id;
                              return InkWell(
                                onTap: () => cubit.changeBranch(context, branch),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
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
                                      branch.name,
                                      style: TextStyle(
                                        color: isSelected ? ColorManager.primary : Colors.grey.shade600,
                                        fontFamily: FontConstants.cairo,
                                        fontSize: 14,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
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
          /* Syncfusion Calendar Body + FAB Stack                                    */
          /* -------------------------------------------------------------------------- */
          body: Stack(
            children: [
              Column(
                children: [
                  /* ── Header برتقالي: ميلادي + هجري + سهمي التنقل ── */
                  Container(
                    height: AppSize.s55,
                    color: ColorManager.primary,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => cubit.goToNextPeriod(context),
                          icon: const Icon(Icons.chevron_right, color: Colors.white, size: AppSize.s28),
                          padding: EdgeInsets.zero,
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
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                _hijriPeriodLabel(cubit.currentDate),
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontFamily: FontConstants.cairo,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => cubit.goToPreviousPeriod(context),
                          icon: const Icon(Icons.chevron_left, color: Colors.white, size: AppSize.s28),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ),
                  /* ── الكليندر ── */
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: Constants.role != UserRole.ACCOUNTANT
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

              /* ------------------------- إعدادات عرض اليوم والأسبوع ------------------------ */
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

              /* ------------------------- إعدادات العرض الشهري ------------------------- */
              monthViewSettings: const MonthViewSettings(
                appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
                showAgenda: false,
                showTrailingAndLeadingDates: false,
                dayFormat: 'EEE',
                monthCellStyle: MonthCellStyle(
                  textStyle: TextStyle(
                      fontSize: 12, fontFamily: FontConstants.cairo),
                ),
              ),

              /* ------------------------- تصميم الخلية الشهرية (ميلادي + هجري) -------------- */
              monthCellBuilder: (BuildContext context, MonthCellDetails details) {
                final DateTime date = details.date;
                final HijriCalendar hijriDate = HijriCalendar.fromDate(date);
                final bool isToday = date.year == DateTime.now().year &&
                    date.month == DateTime.now().month &&
                    date.day == DateTime.now().day;

                return Container(
                  decoration: BoxDecoration(
                    color: isToday
                        ? ColorManager.lightPrimary.withOpacity(0.1)
                        : Colors.white,
                    border: Border.all(color: Colors.grey.shade200, width: 0.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${date.day}م', // الميلادي
                              style: TextStyle(
                                fontSize: 13,
                                fontFamily: FontConstants.cairo,
                                fontWeight: isToday
                                    ? FontWeight.bold
                                    : FontWeight.w600,
                                color: details.visibleDates.contains(date)
                                    ? (isToday ? ColorManager.primary : Colors.black87)
                                    : Colors.grey.shade400,
                              ),
                            ),
                            Text(
                              '${hijriDate.hDay}هـ', // الهجري
                              style: TextStyle(
                                fontSize: 11,
                                fontFamily: FontConstants.cairo,
                                fontWeight: FontWeight.bold,
                                color: isToday
                                    ? ColorManager.primary
                                    : Colors.blueGrey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },

              /* ------------------------- تصميم مربع الحجز (الشياكة هنا) -------------------- */
              appointmentBuilder: (context, calendarAppointmentDetails) {
                final Appointment appointment = calendarAppointmentDetails.appointments.first;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: appointment.color, // لون الحجز اللي هيتحدد يدوي
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Text(
                    appointment.subject, // اسم العميل أو تفاصيل الحجز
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

              /* ------------------------- تنقل بالسحب (swipe) بين الفترات ------------------------- */
              onViewChanged: (ViewChangedDetails details) {
                if (details.visibleDates.isEmpty) return;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!context.mounted) return;
                  final mid = details.visibleDates[details.visibleDates.length ~/ 2];
                  cubit.handleViewChanged(context, mid);
                });
              },

              /* ------------------------- التعامل مع الضغطات ------------------------- */
              onTap: (CalendarTapDetails details) {
                // لو ضغط على حجز موجود
                if (details.targetElement == CalendarElement.appointment) {
                  final Appointment appointment = details.appointments!.first;
                  if (appointment.id != null) {
                    cubit.openOrderDetails(context, appointment.id.toString());
                  }
                } 
                // لو ضغط على خلية اليوم الفاضية عشان يحولها لـ Daily
                else if (details.targetElement == CalendarElement.calendarCell) {
                  if (cubit.branch != null && cubit.periodFilter == FilterPeriod.monthly) {
                    cubit.onChangeDate(context, details.date!);
                    cubit.changePeriodFilter(context, FilterPeriod.daily);
                  }
                }
              },
            ),
                    ),     // close RefreshIndicator
                  ),       // close Padding
                ),         // close Expanded
              ],           // close Column children
            ),             // close Column
              /* ── زرار الإضافة FAB برتقالي ── */
              if (Constants.role != UserRole.ACCOUNTANT)
                Positioned(
                  bottom: kBottomNavigationBarHeight + 16,
                  right: 16,
                  child: FloatingActionButton(
                    onPressed: () => context.push(
                      Routes.addReservation,
                      extra: [cubit.branch, (_) {}, cubit.currentDate],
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
/* كلاس الـ DataSource اللي بيربط الحجوزات بالكليندر الجديدة                 */
/* -------------------------------------------------------------------------- */
class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Appointment> source) {
    appointments = source;
  }
}