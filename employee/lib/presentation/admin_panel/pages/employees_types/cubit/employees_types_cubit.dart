import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/app_enums.dart';
import '../../../../../app/constants.dart';
import '../../../../../domain/models/backend_models.dart';
import '../../../../../domain/usecases/backend/employee_types/get_employee_types_usecase.dart';
import 'employees_types_states.dart';

class EmployeesTypesCubit extends Cubit<EmployeeTypesStates> {
  EmployeesTypesCubit(this._employeeTypesUseCase)
      : super(EmployeeTypesInitState());
  static EmployeesTypesCubit get(context) => BlocProvider.of(context);
  final EmployeeTypesUseCase _employeeTypesUseCase;

  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<EmployeeType> employeeTypes = [];
  getEmployeeTypes(BuildContext context) async {
    isLoading = true;
    emit(EmployeeTypesLoadingState());
    final input = EmployeeTypesUseCaseInputs(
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
        employeeTypes.clear();
        employeeTypes.addAll(result);
        isLoading = false;
        emit(EmployeeTypesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 On Add type                                */
  /* -------------------------------------------------------------------------- */
  onAddType(EmployeeType type) {
    employeeTypes.add(type);
    emit(OnAddTypeState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                   On Edit                                  */
  /* -------------------------------------------------------------------------- */
  onEditType(EmployeeType type) {
    final currentType = employeeTypes.firstWhere((item) => item.id == type.id);
    currentType.arName = type.arName;
    currentType.enName = type.enName;
    emit(OnAddTypeState());
  }

  onDeleteType(EmployeeType type) {
    employeeTypes.remove(type);

    emit(OnRemoveTypeState());
  }
}
