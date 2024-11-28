import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/app_enums.dart';
import '../../../../../app/constants.dart';
import '../../../../../domain/models/backend_models.dart';
import '../../../../../domain/usecases/backend/employee_position/get_employee_positions_usecase.dart';
import 'employees_positions_states.dart';

class EmployeesPositionsCubit extends Cubit<EmployeePositionsStates> {
  EmployeesPositionsCubit(this._employeeTypesUseCase)
      : super(EmployeePositionsInitState());
  static EmployeesPositionsCubit get(context) => BlocProvider.of(context);
  final EmployeePositionsUseCase _employeeTypesUseCase;

  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<EmployeePosition> employeePositions = [];
  getEmployeePositions(BuildContext context) async {
    isLoading = true;
    emit(EmployeePositionsLoadingState());
    final input = EmployeePositionsUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _employeeTypesUseCase.execute(input)).fold(
      (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        context.pop();
      },
      (result) {
        employeePositions.clear();
        employeePositions.addAll(result);
        isLoading = false;
        emit(EmployeePositionsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 On Add type                                */
  /* -------------------------------------------------------------------------- */
  onAddType(EmployeePosition type) {
    employeePositions.add(type);
    emit(OnAddpositionState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                   On Edit                                  */
  /* -------------------------------------------------------------------------- */
  onEditPosition(EmployeePosition type) {
    final currentType =
        employeePositions.firstWhere((item) => item.id == type.id);
    currentType.positionInArabic = type.positionInArabic;
    currentType.positionInEnglish = type.positionInEnglish;
    currentType.role = type.role;
    emit(OnAddpositionState());
  }

  onDeletePosition(EmployeePosition position) {
    employeePositions.remove(position);
    emit(OnRemovePositionState());
  }
}
