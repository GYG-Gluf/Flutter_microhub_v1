import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/branches/delete_branch_usecase.dart';
import '../../../domain/usecases/backend/branches/update_branch_active_usecase.dart';
import '../../../domain/usecases/backend/customers/get_cutomer_usecase.dart';
import '../../../domain/usecases/backend/reports/branches_report_usecase.dart';
import '../../resources/helpers.dart';
import '../../resources/popups_manager.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import 'branches_states.dart';

class BranchesCubit extends Cubit<BranchesStates> {
  BranchesCubit(
    this._appCubit,
    this._branchesUSeCase,
    this._branchesReportUseCase,
    this._deleteBranchUseCase,
    this._updateBranchActiveUseCase,
  ) : super(HomeInitState());

  final AppCubit _appCubit;
  static BranchesCubit get(context) => BlocProvider.of(context);

  /* -------------------------------------------------------------------------- */
  /* Use Cases Declarations                      */
  /* -------------------------------------------------------------------------- */
  final BranchesUseCase _branchesUSeCase;
  final BranchesReportUseCase _branchesReportUseCase;
  final DeleteBranchUseCase _deleteBranchUseCase;
  final UpdateBranchActiveUseCase _updateBranchActiveUseCase;

  DateTime fromDate = DateTime.now();
  DateTime toDate = DateTime.now().add(const Duration(days: 7));

  updateStartDate(DateTime value) {
    fromDate = value;
    onUpdateDate();
  }

  updateEndDate(DateTime value) {
    toDate = value;
    onUpdateDate();
  }

  onUpdateDate() {
    getReport();
  }

  final List<Branch> branches = [];

  final PaginationObject _paginationObject = PaginationObject(
    100, 1, false, Constants.empty, SortType.DESC, null, null, null, null,
  );

  bool loadingBranches = false;

  getBranches() async {
    if (_paginationObject.reachedMaxPages) return;
    branches.clear();
    loadingBranches = true;
    emit(GetBranchesLoadingState());

    final input = BranchesUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      order: _paginationObject.order,
    );

    (await _branchesUSeCase.execute(input)).fold(
      (failure) {
        loadingBranches = false;
        emit(GetBranchesErrorState());
      },
      (result) {
        _appCubit.updateCachedBranchs(result.items);
        branches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /* On Add & Edit Branch                       */
  /* -------------------------------------------------------------------------- */
  onAddBranch(Branch b) {
    branches.add(b);
    emit(AddBranchState());
  }

  onEditBranch(Branch b) {
    for (int i = 0; i < branches.length; i++) {
      if (branches[i].id == b.id) {
        branches[i] = b;
        emit(AddBranchState());
        break;
      }
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Delete & Toggle Active                      */
  /* -------------------------------------------------------------------------- */
  onDeleteBranch(BuildContext context, Branch branch) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من حذف هذا الفرع؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteBranchUseCase.execute(branch.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            branches.removeWhere((element) => element.id == branch.id);
            emit(GetBranchesSuccessState());
          },
        );
      },
    );
  }

  onToggleBranchActive(Branch branch, bool isActive) async {
    PopupsManager.showLoadingDialog();
    // استخدام الكلاس الصح اللي كريتناه في الـ UseCase
    final input = UpdateBranchActiveUseCaseInputs(
        branchId: branch.id, isActive: isActive);

    (await _updateBranchActiveUseCase.execute(input)).fold(
      (failure) {
        PopupsManager.dismiss();
        PopupsManager.showExceptionDialog(failure.message);
      },
      (_) {
        PopupsManager.dismiss();
        final index = branches.indexWhere((element) => element.id == branch.id);
        if (index != -1) {
          branches[index].isActive = isActive;
          emit(GetBranchesSuccessState());
        }
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /* Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  double totalDeposit = 0;
  double totalRemaining = 0;

  bool get seeReports => (Constants.role == UserRole.SUPERADMIN ||
      Constants.role == UserRole.ACCOUNTANT ||
      Constants.role == UserRole.ADMIN);

  List<BranchReport> branchesReport = [];

  getReport() {
    if (!seeReports) return;
    loadingRepoort = true;
    emit(GetReportLoadingState());
    _branchesReportUseCase
        .execute(
          BranchesReportUseCaseInputs(
            fromDate: fromDate,
            toDate: toDate,
          ),
        )
        .then(
          (usecase) => usecase.fold(
            (failure) {
              loadingRepoort = false;
              emit(GetReportErrorState());
            },
            (report) {
              loadingRepoort = false;
              branchesReport.clear();
              branchesReport.addAll(report);
              totalDeposit = 0;
              totalRemaining = 0;
              for (var item in branchesReport) {
                totalDeposit += item.totalDeposits;
                totalRemaining += item.totalRemaining;
              }
              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /* Can Add Branch                             */
  /* -------------------------------------------------------------------------- */
  bool get canAddBranch => (Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.SUPERADMIN);

  /* -------------------------------------------------------------------------- */
  /* Search Customer                            */
  /* -------------------------------------------------------------------------- */
  final searchController = TextEditingController();

  getCustomer(BuildContext contedxt) async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    instance<GetCustomerUseCase>().execute(searchController.text.trim()).then(
        (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(
                  AppStrings.customerNotFound.tr());
            },
            (resut) {
              PopupsManager.dismiss();
              contedxt.push(Routes.customerDetails, extra: resut);
            },
          ),
        );
  }

  onClientPhoneChanged(BuildContext context, String value) {
    if (value.length == 9) {
      getCustomer(context);
    }
  }
}