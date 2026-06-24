import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

import '../../../../domain/usecases/backend/branches/branch_time_frames_usecase.dart';
import '../../../../domain/usecases/backend/branches/edit_time_frame_usecase.dart';
import '../../../common/freezed/freezed.dart';
import 'branch_time_frame_states.dart';

class BranchTimeFrameCubit extends Cubit<BranchTimeFrameStates> {
  BranchTimeFrameCubit(
    this.branch,
    this.onUpdateTimeFrames,
    this._timeFramesUseCase,
    this._editBranchTimeFrameUseCase,
  ) : super(BranchTimeFrameInitState());
  static BranchTimeFrameCubit get(context) => BlocProvider.of(context);
  final Branch branch;
  final Function(List<DayTimeFrameObject>) onUpdateTimeFrames;
  final GetBranchTimeFramesUseCase _timeFramesUseCase;
  final EditBranchTimeFrameUseCase _editBranchTimeFrameUseCase;

  WeekTimeFrameObject timeFrames = WeekTimeFrameObject(
    instance<SystemLookUp>().days.firstWhere(
          (day) => day.id == DateTime.now().localWeekDay,
        ),
    [],
  );

  bool get canUpdate =>
      Constants.role == UserRole.ADMIN || Constants.role == UserRole.SUPERADMIN;

  bool loadingTimeFrames = false;

  List<TimeSlot> convertTimeOfDayToTimeSlot(List<dynamic> timeOfDayList) {
    List<TimeSlot> timeSlots = [];
    if (timeOfDayList.isEmpty || timeOfDayList.length % 2 != 0) {
      return timeSlots;
    }

    for (int i = 0; i < timeOfDayList.length; i += 2) {
      int fromHour = 0, fromMinute = 0;
      int toHour = 0, toMinute = 0;

      if (timeOfDayList[i] is String) {
        final fParts = timeOfDayList[i].toString().split(':');
        fromHour = int.tryParse(fParts[0]) ?? 0;
        fromMinute = int.tryParse(fParts[1]) ?? 0;
      } else if (timeOfDayList[i] is TimeOfDay) {
        fromHour = timeOfDayList[i].hour;
        fromMinute = timeOfDayList[i].minute;
      }

      if (timeOfDayList[i + 1] is String) {
        final tParts = timeOfDayList[i + 1].toString().split(':');
        toHour = int.tryParse(tParts[0]) ?? 0;
        toMinute = int.tryParse(tParts[1]) ?? 0;
      } else if (timeOfDayList[i + 1] is TimeOfDay) {
        toHour = timeOfDayList[i + 1].hour;
        toMinute = timeOfDayList[i + 1].minute;
      }

      final fromDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        fromHour > 23 ? 23 : fromHour,
        fromMinute,
      );

      final toDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        toHour > 23 ? 23 : toHour,
        toMinute,
      );

      timeSlots.add(TimeSlot(fromDateTime, toDateTime, 0));
    }
    return timeSlots;
  }

  initTimeFrames(BuildContext context) {
    loadingTimeFrames = true;
    emit(InitFramesLoadingState());

    (_timeFramesUseCase.execute(branch.id)).then(
      (result) => result.fold(
        (failure) {
          final branchFrames = <DayTimeFrameObject>[];

          for (var item in instance<SystemLookUp>().days) {
            branchFrames.add(DayTimeFrameObject(item, []));
          }

          branchFrames.sort((a, b) => a.day.id.compareTo(b.day.id));
          timeFrames = timeFrames.copyWith(daysFrames: branchFrames);
          loadingTimeFrames = false;
          emit(InitFramesErrorState());
        },
        (currentFrames) {
          final branchFrames = <DayTimeFrameObject>[];

          for (var item in currentFrames) {
            List<TimeSlot> slots =
                convertTimeOfDayToTimeSlot(item.workingHours);

            if (slots.isEmpty && item.workingHours.isNotEmpty) {
              continue;
            }

            branchFrames.add(DayTimeFrameObject(item.weekDay, slots));
          }

          for (var item in instance<SystemLookUp>().days) {
            if (branchFrames.where((day) => day.day.id == item.id).isEmpty) {
              branchFrames.add(DayTimeFrameObject(item, []));
            }
          }

          branchFrames.sort((a, b) => a.day.id.compareTo(b.day.id));

          timeFrames = timeFrames.copyWith(daysFrames: branchFrames);

          loadingTimeFrames = false;
          emit(InitFramesSuccessState());
        },
      ),
    );
  }

  List<TimeSlot> processTimeSlots(List<TimeSlot> workingHours) {
    List<DateTime> selectedSlots = initExistSlots(workingHours);

    if (selectedSlots.length % 2 != 0) {
      return []; 
    }

    List<TimeSlot> slots = [];
    for (int i = 0; i < selectedSlots.length; i += 2) {
      final from = selectedSlots[i].toLocal();
      final to = selectedSlots[i + 1].toLocal();

      final slot = TimeSlot(from, to, 0);
      slots.add(slot);
    }

    return slots;
  }

  List<DateTime> initExistSlots(List<TimeSlot> workingHours) {
    List<DateTime> slots = [];
    for (var timeSlot in workingHours) {
      slots.add(timeSlot.from);
      slots.add(timeSlot.to);
    }
    return slots;
  }

  Future<String> getTimeZone() async {
    var timezone = await FlutterTimezone.getLocalTimezone();
    String tzString = timezone.toString();
    return tzString;
  }

  saveTimeFrames(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    (await _editBranchTimeFrameUseCase.execute(
      BranchDayFrameUseCaseInputs(
        branchId: branch.id,
        dayOfWeek: timeFrames.selectedDay!,
        workingHours: _initActiePeriodsByDay(
          timeFrames.daysFrames.firstWhere(
            (day) => day.day.id == timeFrames.selectedDay!.id,
          ),
        ),
        timeZoneName: await getTimeZone(),
      ),
    ))
        .fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (_) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
      },
    );
  }

  List<String> _initActiePeriodsByDay(DayTimeFrameObject day) {
    final result = <String>[];

    for (var item in day.activePeriods) {
      DateTime from = item.from;
      DateTime to = item.to;

      // ضبط فورمات الوقت عشان يكون "HH:mm" ويقبله السيرفر
      final fromStr =
          "${from.hour.toString().padLeft(2, '0')}:${from.minute.toString().padLeft(2, '0')}";
      
      final toStr =
          "${to.hour == 0 ? 24 : to.hour.toString().padLeft(2, '0')}:${to.minute.toString().padLeft(2, '0')}";

      result.add(fromStr);
      result.add(toStr);
    }

    return result;
  }

  TimeOfDay _toTime(DateTime date) =>
      TimeOfDay(hour: date.hour, minute: date.minute);

  selectDay(WeekDay day) {
    timeFrames = timeFrames.copyWith(selectedDay: day);
    emit(SelectDayState());
  }

  onSelectDayPeriod(TimeSlot period) {
    if (!canUpdate) return;
    final currentFrames = timeFrames.daysFrames.toList();

    for (int i = 0; i < currentFrames.length; i++) {
      if (currentFrames[i].day.id == timeFrames.selectedDay!.id) {
        final currentPeriods = currentFrames[i].activePeriods.toList();
        if (currentPeriods
            .where((hour) =>
                hour.from.hour == period.from.hour &&
                hour.from.minute == period.from.minute)
            .isNotEmpty) {
          currentPeriods.removeWhere((hour) =>
              hour.from.hour == period.from.hour &&
              hour.from.minute == period.from.minute);
        } else {
          DateTime adjustedFrom = period.from;
          DateTime adjustedTo = period.to;
          if (period.from.hour == 23 && period.to.hour == 0) {
            adjustedFrom = period.from.copyWith(hour: 23, minute: 0);
            adjustedTo = period.to.copyWith(hour: 23, minute: 59);
          }
          currentPeriods
              .add(TimeSlot(adjustedFrom, adjustedTo, period.duration));
        }

        currentFrames[i] =
            currentFrames[i].copyWith(activePeriods: currentPeriods);
        timeFrames = timeFrames.copyWith(daysFrames: currentFrames);
        emit(SelectPeriodState());
        break;
      }
    }
  }

  List<TimeSlot> getDayPeriods(WeekDay day) => timeFrames.daysFrames.isEmpty
      ? []
      : timeFrames.daysFrames
          .firstWhere((DayTimeFrameObject item) => item.day.id == day.id)
          .activePeriods;
}