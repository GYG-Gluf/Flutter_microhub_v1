import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/get_deleted_branches_usecase.dart';
import '../../../domain/usecases/backend/branches/hard_delete_branch_usecase.dart';
import '../../../domain/usecases/backend/branches/restore_branch_usecase.dart';
import '../../../domain/usecases/backend/employees/get_deleted_employees_usecase.dart';
import '../../../domain/usecases/backend/employees/hard_delete_employee_usecase.dart';
import '../../../domain/usecases/backend/employees/restore_employee_usecase.dart';
import '../../../domain/usecases/backend/services/get_deleted_services_usecase.dart';
import '../../../domain/usecases/backend/services/hard_delete_service_usecase.dart';
import '../../../domain/usecases/backend/services/restore_service_usecase.dart';
import '../../resources/helpers.dart';
import '../../resources/popups_manager.dart';
import 'trash_states.dart';

class TrashCubit extends Cubit<TrashStates> {
  TrashCubit(
    this._getDeletedBranches,
    this._restoreBranch,
    this._hardDeleteBranch,
    this._getDeletedEmployees,
    this._restoreEmployee,
    this._hardDeleteEmployee,
    this._getDeletedServices,
    this._restoreService,
    this._hardDeleteService,
  ) : super(TrashInitState());

  static TrashCubit get(context) => BlocProvider.of(context);

  final GetDeletedBranchesUseCase _getDeletedBranches;
  final RestoreBranchUseCase _restoreBranch;
  final HardDeleteBranchUseCase _hardDeleteBranch;
  final GetDeletedEmployeesUseCase _getDeletedEmployees;
  final RestoreEmployeeUseCase _restoreEmployee;
  final HardDeleteEmployeeUseCase _hardDeleteEmployee;
  final GetDeletedServicesUseCase _getDeletedServices;
  final RestoreServiceUseCase _restoreService;
  final HardDeleteServiceUseCase _hardDeleteService;

  List<Branch> deletedBranches = [];
  List<Employee> deletedEmployees = [];
  List<SystemService> deletedServices = [];

  bool loading = false;

  /* -------------------------------------------------------------------------- */
  /*                                 Load All                                   */
  /* -------------------------------------------------------------------------- */
  loadAll() async {
    loading = true;
    emit(TrashLoadingState());

    final results = await Future.wait([
      _getDeletedBranches.execute(),
      _getDeletedEmployees.execute(),
      _getDeletedServices.execute(),
    ]);

    results[0].fold((_) {}, (data) => deletedBranches = data as List<Branch>);
    results[1].fold((_) {}, (data) => deletedEmployees = data as List<Employee>);
    results[2].fold((_) {}, (data) => deletedServices = data as List<SystemService>);

    loading = false;
    emit(TrashSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Branch Actions                               */
  /* -------------------------------------------------------------------------- */
  onRestoreBranch(BuildContext context, Branch branch) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل تريد استرداد هذا الفرع؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _restoreBranch.execute(branch.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedBranches.removeWhere((b) => b.id == branch.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }

  onHardDeleteBranch(BuildContext context, Branch branch) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من الحذف النهائي لهذا الفرع؟ لا يمكن التراجع.",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _hardDeleteBranch.execute(branch.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedBranches.removeWhere((b) => b.id == branch.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Employee Actions                              */
  /* -------------------------------------------------------------------------- */
  onRestoreEmployee(BuildContext context, Employee employee) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل تريد استرداد هذا الموظف؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _restoreEmployee.execute(employee.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedEmployees.removeWhere((e) => e.id == employee.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }

  onHardDeleteEmployee(BuildContext context, Employee employee) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من الحذف النهائي لهذا الموظف؟ لا يمكن التراجع.",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _hardDeleteEmployee.execute(employee.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedEmployees.removeWhere((e) => e.id == employee.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Service Actions                               */
  /* -------------------------------------------------------------------------- */
  onRestoreService(BuildContext context, SystemService service) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل تريد استرداد هذه الخدمة؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _restoreService.execute(service.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedServices.removeWhere((s) => s.id == service.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }

  onHardDeleteService(BuildContext context, SystemService service) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من الحذف النهائي لهذه الخدمة؟ لا يمكن التراجع.",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _hardDeleteService.execute(service.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            deletedServices.removeWhere((s) => s.id == service.id);
            emit(TrashSuccessState());
          },
        );
      },
    );
  }
}
