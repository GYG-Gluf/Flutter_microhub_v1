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
import '../../common/freezed/freezed.dart';
import 'customers_states.dart';

class CustomersCubit extends Cubit<CustomersStates> {
  CustomersCubit(
    this._employeesUseCase,
    this._branchesUseCase,
    this._getCustomerUseCase,
  ) : super(CustomersInitState());
  static CustomersCubit get(context) => BlocProvider.of(context);
  final CustomersUseCase _employeesUseCase;
  final BranchesUseCase _branchesUseCase;
  final GetCustomerUseCase _getCustomerUseCase;
  final List<Customer> customers = [];
  PaginationObject _paginationObject = PaginationObject(
    10,
    0,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  onRefresh() {
    customers.clear();
    _paginationObject = _paginationObject.copyWith(
      currentPage: 0,
      reachedMaxPages: false,
    );
    getCustomers();
  }

  onTextSearch(String text) {
    _paginationObject = _paginationObject.copyWith(employeeName: text);
    onRefresh();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Get Customers                               */
  /* -------------------------------------------------------------------------- */
  bool loadingCustomers = false;
  getCustomers() async {
    if (_paginationObject.reachedMaxPages || loadingCustomers) return;

    _paginationObject = _paginationObject.copyWith(
      currentPage: _paginationObject.currentPage + 1,
    );
    loadingCustomers = true;
    emit(GetCustomersLoadingState());

    final input = CustomersUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      keyword: _paginationObject.employeeName,
      branch: selectedBranch?.id,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingCustomers = false;
        emit(GetCustomersErrorState());
      },
      (result) {
        if (result.items.length < _paginationObject.limit) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }

        customers.addAll(result.items);
        loadingCustomers = false;
        emit(GetCustomersSuccessState());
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

  onCreateEmployee(Customer e) {
    customers.insert(0, e);
    emit(GetCustomersSuccessState());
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
