import 'package:easybook/domain/usecases/backend/customers/get_cutomer_usecase.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/customers/customers_usecase.dart';
import '../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../domain/usecases/backend/receipts/get_receipts_usecase.dart';
import '../../common/freezed/freezed.dart';
import 'receipts_states.dart';

class ReceiptsCubit extends Cubit<ReceiptsStates> {
  ReceiptsCubit(
      this._employeesUseCase, this._branchesUseCase, this._getCustomerUseCase)
      : super(ReceiptsInitState());
  static ReceiptsCubit get(context) => BlocProvider.of(context);
  final ReceiptsUseCase _employeesUseCase;
  final BranchesUseCase _branchesUseCase;
  final GetCustomerUseCase _getCustomerUseCase;
  final List<OrderReceipt> receipts = [];
  PaginationObject _paginationObject = PaginationObject(
    10,
    0,
    false,
    Constants.empty,
    SortType.ASC,
    null,
    null,
    null,
    null,
  );

  late DateTime fromDate = DateTime.now();
  late DateTime toDate = DateTime.now().add(const Duration(days: 7));

  updateStartDate(DateTime value) {
    fromDate = value;
    onRefresh();
  }

  updateEndDate(DateTime value) {
    toDate = value;
    onRefresh();
  }

  onRefresh() {
    receipts.clear();
    _paginationObject = _paginationObject.copyWith(
      currentPage: 0,
      reachedMaxPages: false,
    );
    getReceipts();
  }

  onTextSearch(String text) {
    _paginationObject = _paginationObject.copyWith(employeeName: text);
    onRefresh();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Get Receipts                               */
  /* -------------------------------------------------------------------------- */
  bool loadingReceipts = false;
  getReceipts() async {
    if (_paginationObject.reachedMaxPages || loadingReceipts) return;

    _paginationObject = _paginationObject.copyWith(
      currentPage: _paginationObject.currentPage + 1,
    );
    loadingReceipts = true;
    emit(GetReceiptsLoadingState());

    final input = ReceiptsUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      branch: selectedBranch?.id,
      fromDate: fromDate,
      order: SortType.DESC,
      toDate: toDate,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingReceipts = false;
        emit(GetReceiptsErrorState());
      },
      (result) {
        if (result.items.length < _paginationObject.limit) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }

        receipts.addAll(result.items);
        loadingReceipts = false;
        emit(GetReceiptsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  Branch? selectedBranch;
  getBranches() async {
    loadingBranches = true;
    emit(GetBranchesLoadingState());
    final input = BranchesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _branchesUseCase.execute(input)).fold(
      (failure) {
        loadingBranches = false;
        emit(GetBranchesErrorState());
      },
      (result) {
        availableBranches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  onSelectBranch(Branch? b) {
    selectedBranch = b;
    onRefresh();
    emit(SelectBranchState());
  }

  /* -------------------------------------------------------------------------- */
  /*                              Customer Details                              */
  /* -------------------------------------------------------------------------- */
  getCustomerDetails(BuildContext context, Customer customer) {
    PopupsManager.showLoadingDialog();
    _getCustomerUseCase.execute(customer.phoneNumber).then(
          (usease) => usease.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              PopupsManager.dismiss();
              context.push(Routes.customerDetails, extra: result);
            },
          ),
        );
  }
}
