import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
// استدعاء المكتبات الجديدة
import 'package:hijri/hijri_calendar.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../../app/constants.dart';
import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart';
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
              /* Period Button Builder                            */
              /* -------------------------------------------------------------------------- */
              PopupMenuButton<FilterPeriod>(
                color: ColorManager.white,
                child: Row(
                  children: [
                    Text(
                      cubit.periodFilter.localName,
                      style: context.textTheme.titleLarge,
                    ),
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: AppPadding.p10),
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
              const SizedBox(width: AppSize.s20),
              /* -------------------------------------------------------------------------- */
              /* Refresh Button                               */
              /* -------------------------------------------------------------------------- */
              IconButton(
                onPressed: () => cubit.initCalendar(context),
                icon: const Icon(Icons.refresh),
              ),
              const SizedBox(width: AppSize.s10),
            ],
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
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: AppPadding.p10),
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
            bottom: PreferredSize(
                    preferredSize: Size.fromHeight(
                      AppSize.s45 + (Constants.role == UserRole.ACCOUNTANT ? 0 : AppSize.s45),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /* ------------ شريط تنقل الشهور / الأسبوع / اليوم ------------ */
                        Container(
                          height: AppSize.s45,
                          color: ColorManager.primary,
                          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p4),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => cubit.goToNextPeriod(context),
                                icon: const Icon(Icons.chevron_right, color: Colors.white, size: AppSize.s28),
                                padding: EdgeInsets.zero,
                              ),
                              Expanded(
                                child: Text(
                                  _periodLabel(cubit, context),
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    color: ColorManager.white,
                                    fontFamily: FontConstants.cairo,
                                    fontWeight: FontWeight.bold,
                                  ),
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
                        /* ------------ زر إضافة الحجز (مخفي للمحاسب) ------------ */
                        if (Constants.role != UserRole.ACCOUNTANT)
                          Container(
                            width: double.infinity,
                            color: ColorManager.white,
                            child: TextButton.icon(
                              onPressed: () => context.push(
                                Routes.addReservation,
                                extra: [
                                  cubit.branch,
                                  (_) {},
                                  cubit.currentDate,
                                ],
                              ).then((_) {
                                if (context.mounted) cubit.initCalendar(context);
                              }),
                              label: Text(AppStrings.addReservation.tr()),
                              icon: const Icon(CupertinoIcons.plus),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
          /* -------------------------------------------------------------------------- */
          /* Syncfusion Calendar Body                          */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => cubit.initCalendar(context),
            child: SfCalendar(
              controller: cubit.syncfusionController,
              view: cubit.getSyncfusionView(cubit.periodFilter),
              firstDayOfWeek: 6, // بداية الأسبوع السبت
              initialDisplayDate: cubit.currentDate,
              dataSource: MeetingDataSource(cubit.appointmentsList),
              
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
                appointmentDisplayMode: MonthAppointmentDisplayMode.appointment, // لعرض الحجز كمربع ملون
                showAgenda: false,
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
                              date.day.toString(), // الميلادي
                              style: TextStyle(
                                fontSize: 14,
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
                              hijriDate.hDay.toString(), // الهجري
                              style: TextStyle(
                                fontSize: 12,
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
          ),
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