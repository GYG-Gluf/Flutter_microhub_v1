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
import 'package:flutter_native_timezone_updated_gradle/flutter_native_timezone.dart';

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

  /* -------------------------------------------------------------------------- */
  /*                           initialize Time Frames                           */
  /* -------------------------------------------------------------------------- */
  bool loadingTimeFrames = false;
// Assuming you have a TimeSlot class like this:

// Example conversion function:
  List<TimeSlot> convertTimeOfDayToTimeSlot(List<TimeOfDay> timeOfDayList) {
    List<TimeSlot> timeSlots = [];
    for (int i = 0; i < timeOfDayList.length; i += 2) {
      final from = timeOfDayList[i];
      final to = timeOfDayList[i + 1];

      final fromDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        from.hour,
        from.minute,
      );

      final toDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        to.hour,
        to.minute,
      );

      timeSlots.add(TimeSlot(
          fromDateTime, toDateTime, 0)); // Adjust the third parameter as needed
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
            // Assuming you now have a List<TimeOfDay> in item.workingHours
            List<TimeSlot> slots =
                convertTimeOfDayToTimeSlot(item.workingHours);

            // If slots are empty or invalid, skip processing this day
            if (slots.isEmpty) {
              print('Error processing working hours for ${item.weekDay}');
              continue;
            }

            branchFrames.add(DayTimeFrameObject(item.weekDay, slots));
          }

          // Ensure all days from SystemLookUp are included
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

// Convert DateTime slots (from workingHours) into TimeSlot objects

// Function to process time slots
  List<TimeSlot> processTimeSlots(List<TimeSlot> workingHours) {
    List<DateTime> selectedSlots = initExistSlots(workingHours);

    // Ensure workingHours list has an even length
    if (selectedSlots.length % 2 != 0) {
      // Handle the error: log or ignore the last unpaired item
      print('Error: Working hours list is not an even number of elements!');
      return []; // Return an empty list to indicate error
    }

    // Safely pair them into slots
    List<TimeSlot> slots = [];
    for (int i = 0; i < selectedSlots.length; i += 2) {
      final from = selectedSlots[i].toLocal();
      final to = selectedSlots[i + 1].toLocal();

      final slot = TimeSlot(from, to, 0);
      slots.add(slot);
    }

    return slots;
  }

// Function to extract DateTime objects from working hours
  List<DateTime> initExistSlots(List<TimeSlot> workingHours) {
    List<DateTime> slots = [];
    for (var timeSlot in workingHours) {
      slots.add(timeSlot.from);
      slots.add(timeSlot.to);
    }
    return slots;
  }

  Future getTimeZone() async {
    String timezone = await FlutterNativeTimezone.getLocalTimezone();
    print("Current Timezone: $timezone");
    return timezone;
  }

  /* -------------------------------------------------------------------------- */
  /*                              Save Time Frames                              */
  /* -------------------------------------------------------------------------- */
  saveTimeFrames(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    print('Active periods:');
    timeFrames.daysFrames
        .firstWhere(
          (day) => day.day.id == timeFrames.selectedDay!.id,
        )
        .activePeriods
        .forEach((period) {
      print('From: ${period.from}, To: ${period.to}');
    });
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
        // onUpdateTimeFrames.call(timeFrames.daysFrames);
      },
    );
  }

  List<TimeOfDay> _initActiePeriodsByDay(DayTimeFrameObject day) {
    print('Active periods for day ${day.day.id}:');
    for (var period in day.activePeriods) {
      print('From: ${period.from}, To: ${period.to}');
    }

    final result = <TimeOfDay>[];

    for (var item in day.activePeriods) {
      DateTime to = item.to;
      if (to.hour == 0) {
        to = to.copyWith(hour: 24);
      }
      result.add(_toTime(item.from));
      result.add(_toTime(to));
    }

    // Debug prints
    print('Resulting TimeOfDay list: $result');
    return result;
  }

  TimeOfDay _toTime(DateTime date) =>
      TimeOfDay(hour: date.hour, minute: date.minute);

  /* -------------------------------------------------------------------------- */
  /*                                 Select Day                                 */
  /* -------------------------------------------------------------------------- */
  selectDay(WeekDay day) {
    timeFrames = timeFrames.copyWith(selectedDay: day);
    emit(SelectDayState());
  }

  onSelectDayPeriod(TimeSlot period) {
    if (!canUpdate) return;
    print(period.from);
    print(period.to);
    final currentFrames = timeFrames.daysFrames.toList();

    for (int i = 0; i < currentFrames.length; i++) {
      if (currentFrames[i].day.id == timeFrames.selectedDay!.id) {
        final currentPeriods = currentFrames[i].activePeriods.toList();
        /* ---------------------------- Switch Selection ---------------------------- */
        if (currentPeriods
            .where((hour) =>
                hour.from.hour == period.from.hour &&
                hour.from.minute == period.from.minute)
            .isNotEmpty) {
          currentPeriods.removeWhere((hour) =>
              hour.from.hour == period.from.hour &&
              hour.from.minute == period.from.minute);
        } else {
          // Adjust the period if it is from 11 PM to 12 PM
          DateTime adjustedFrom = period.from;
          DateTime adjustedTo = period.to;
          if (period.from.hour == 23 && period.to.hour == 0) {
            adjustedFrom = period.from.copyWith(hour: 23, minute: 0);
            adjustedTo = period.to.copyWith(hour: 23, minute: 59);
          }
          currentPeriods
              .add(TimeSlot(adjustedFrom, adjustedTo, period.duration));
        }

        /* ------------------------------ Save Changes ------------------------------ */
        currentFrames[i] =
            currentFrames[i].copyWith(activePeriods: currentPeriods);
        timeFrames = timeFrames.copyWith(daysFrames: currentFrames);
        print(currentFrames[i].activePeriods.toList());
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
