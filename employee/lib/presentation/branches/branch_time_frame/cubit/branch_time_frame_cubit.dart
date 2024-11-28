import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/usecases/backend/branches/add_time_frame_usecase.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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

  DateTime _toTimeSlot(TimeOfDay day) => DateTime.utc(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        day.hour,
        day.minute,
      );

  initTimeFrames(BuildContext context) {
    loadingTimeFrames = true;
    emit(InitFramesLoadingState());
    (_timeFramesUseCase.execute(branch.id)).then(
      (result) => result.fold(
        (failre) {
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
            List<TimeSlot> slots = [];
            List<DateTime> selectedSlots = initExistSlots(item.workingHours);
            for (int i = 0; i < selectedSlots.length; i += 2) {
              final from = selectedSlots[i].toLocal();

              DateTime current = from.add(const Duration(hours: 1));

              DateTime to = selectedSlots[i + 1].toLocal();
              // if (to.hour == 0) {
              //   to = to.copyWith(hour: 24);
              // }
              final slot = TimeSlot(
                from,
                current,
                0,
              );
              slots.add(slot);

              while (current.hour < (to.hour == 0 ? 23 : to.hour)) {
                final next = current.copyWith(hour: current.hour + 1);
                final slot = TimeSlot(current, next, 0);

                current = next;
                slots.add(slot);
              }

              if (to.hour == 0) {
                final slot = TimeSlot(current, to, 0);
                slots.add(slot);
              }
            }

            branchFrames.add(
              DayTimeFrameObject(item.weekDay, slots),
            );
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

  List<DateTime> initExistSlots(List<TimeOfDay> list) {
    final List<DateTime> result = [];
    final today = DateTime.now();
    final utc = DateTime.utc(today.year, today.month, today.day);
    for (var item in list) {
      var handled = utc.copyWith(hour: item.hour, minute: item.minute);
      result.add(handled);
    }
    return result;
  }

  /* -------------------------------------------------------------------------- */
  /*                              Save Time Frames                              */
  /* -------------------------------------------------------------------------- */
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
    final data = <TimeSlot>[];
    final result = <TimeOfDay>[];
    List<TimeSlot> activePeriods = [];

    for (var item in day.activePeriods.toList()) {
      DateTime to = item.to;
      if (to.hour == 0) {
        to = to.copyWith(hour: 24);
      }
      activePeriods.add(TimeSlot(item.from, item.to, 0));
    }

    final today = DateTime.now();

    for (int i = 0; i < activePeriods.length; i++) {
      final item = activePeriods[i];

      item.from = item.from
          .copyWith(year: today.year, month: today.month, day: today.day)
          .toUtc();

      item.to = item.to
          .copyWith(year: today.year, month: today.month, day: today.day)
          .toUtc();

      activePeriods[i] = item;
    }

    activePeriods.sort((a, b) => a.from.compareTo(b.from));

    for (var period in activePeriods) {
      /* ---------------------------- Initialize Result --------------------------- */
      if (data.isEmpty) {
        data.add(period);
        continue;
      }

      if (data.last.to.hour == period.from.hour) {
        final lastItem = data.last;
        data.remove(lastItem);
        var item = TimeSlot(lastItem.from, period.to, 0);
        data.add(item);
      } else {
        data.add(period);
      }
    }

    for (var item in data) {
      result.add(_toTime(item.from.toUtc()));
      result.add(_toTime(item.to.toUtc()));
    }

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
    final currentFrames = timeFrames.daysFrames.toList();

    for (int i = 0; i < currentFrames.length; i++) {
      if (currentFrames[i].day.id == timeFrames.selectedDay!.id) {
        final currentPeriods = currentFrames[i].activePeriods.toList();
        /* ---------------------------- Switch Selection ---------------------------- */
        if (currentPeriods
            .where((hour) => hour.from.hour == period.from.hour)
            .isNotEmpty) {
          currentPeriods
              .removeWhere((hour) => hour.from.hour == period.from.hour);
        } else {
          currentPeriods.add(period);
        }

        /* ------------------------------ Save Changes ------------------------------ */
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
