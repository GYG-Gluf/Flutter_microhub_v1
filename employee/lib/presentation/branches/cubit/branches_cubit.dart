import 'package:easybook/app/constants.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/reports/branches_report_usecase.dart';
import 'branches_states.dart';

class BranchesCubit extends Cubit<BranchesStates> {
  BranchesCubit(this._branchesUSeCase, this._branchesReportUseCase)
      : super(HomeInitState());
  static BranchesCubit get(context) => BlocProvider.of(context);

  /* -------------------------------------------------------------------------- */
  /*                                Use Case Call                               */
  /* -------------------------------------------------------------------------- */
  final BranchesUseCase _branchesUSeCase;
  final BranchesReportUseCase _branchesReportUseCase;
  final List<Branch> branches = [];

  PaginationObject _paginationObject = PaginationObject(
    100,
    1,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );
  bool loadingBranches = false;
  getBranches() async {
    if (_paginationObject.reachedMaxPages) return;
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
        if (result.totalPages <= _paginationObject.currentPage) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }
        _paginationObject = _paginationObject.copyWith(
          currentPage: result.currentPage,
        );
        branches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                On Add Branch                               */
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
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  double totalDeposit = 0;
  double totalRemaining = 0;
  List<BranchReport> branchesReport = [];
  getReport() {
    loadingRepoort = true;
    emit(GetReportLoadingState());
    _branchesReportUseCase.execute(BranchesReportUseCaseInputs()).then(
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
  /*                               Can Add Branch                               */
  /* -------------------------------------------------------------------------- */
  bool get canAddBranch => (Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.SUPERADMIN);
}
