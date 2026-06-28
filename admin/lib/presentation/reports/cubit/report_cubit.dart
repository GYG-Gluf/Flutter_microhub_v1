import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/data/network/request/backend/requests.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';
import 'package:easybook/domain/usecases/backend/branches/branches_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/orders_by_employee_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/payment_getaway_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/services_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/reports/admin_report_usecase.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/reports/view/pdf_view.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/payment_methods/get_payment_method_usecase.dart';
import 'report_states.dart';

class ReportCubit extends Cubit<ReportStates> {
  ReportCubit(
    this._appCubit,
    this._branchesUseCase,
    this._ordersByEmployeeUseCase,
    this._paymentGetawayReportUseCase,
    this._servicesReportUseCase,
    this._backendRepository,
  ) : super(AnalysisHomeInitState());
  static ReportCubit get(context) => BlocProvider.of(context);
  final AppCubit _appCubit;
  final OrdersByEmployeeUseCase _ordersByEmployeeUseCase;
  final PaymentGetawayReportUseCase _paymentGetawayReportUseCase;
  final ServicesReportsUseCase _servicesReportUseCase;
  final BackendRepository _backendRepository;

  bool loadingOrders = false;
  final List<ReservationOrder> availableOrders = [];
  bool loadingPaymentGetaway = false;
  final List<PaymentGetawayReport> availablePaymentGetaway = [];

  bool loadingServices = false;
  final List<ServicesReport> availableServices = [];

  onAdminReportTextSearch(String text) {
    _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
      filterText: text,
      reachedMaxPages: false,
      currentPage: 0,
    );
    adminReports.clear();
    getAdminReport();
  }

  onPaymentReportTextSearch(String text) {
    filterTextPayment = text;
    getPaymentGetawayReport(
      filterText: text,
    );
  }

  onServicesReportTextSearch(String text) {
    filterTextServices = text;
    getServicesReport(
      filterText: text,
    );
  }
/* -------------------------------------------------------------------------- */
/*                               Get Branches                                 */
/* -------------------------------------------------------------------------- */

  final BranchesUseCase _branchesUseCase;
  Branch branch = Branch("", "", "", "");
  bool forceUpdate = false;

  void changeBranch(BuildContext context, int screenIndex,
      {required Branch b}) async {
    branch = b;

    loadingAdminReports = false;
    adminReports.clear();

    _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
      reachedMaxPages: false,
      currentPage: 0,
    );
    emit(ChangeBranchState());

    debugPrint(branch.toString());
    debugPrint(availableBranches.toString());

    if (branch.id == "") {
      for (var br in availableBranches) {
        await getAdminReportForAllBranches(br.id);
      }
    } else {
      await getAdminReport();
    }
    emit(ChangeBranchState());
  }

  bool loadingBranches = false;
  final List<Branch> availableBranches = [];

  getBranches(BuildContext context, int screenIndex) async {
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
        _appCubit.updateCachedBranchs(result.items);
        availableBranches.clear();
        availableBranches.addAll(result.items);
        if (availableBranches.isNotEmpty) {
          changeBranch(context, screenIndex, b: Branch("", "", "", ""));
        }

        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }
  ///////////////////////////// getAdminReportForAllBranches/////////////////

  getAdminReportForAllBranches(String branchId) async {
    debugPrint(loadingAdminReports.toString());
    if (loadingAdminReports) return;

    _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
      currentPage: _adminReportPaginationObject.currentPage + 1,
    );

    loadingAdminReports = true;
    emit(GetAdminReportLoadingState());

    final input = AdminReportUseCaseInputs(
      page: _adminReportPaginationObject.currentPage,
      limit: _adminReportPaginationObject.limit,
      fromDate: fromDate,
      toDate: toDate,
      branch: branchId,
      keyword: _adminReportPaginationObject.filterText,
    );

    (await instance<AdminReportUseCase>().execute(input)).fold(
      (failure) {
        loadingAdminReports = false;
        emit(GetAdminReportErrorState());
      },
      (result) {
        if (result.items.isNotEmpty) {
          final newItems = result.items
              .where((item) => !adminReports.contains(item))
              .toList();
          adminReports.addAll(newItems);
        }

        if (result.items.length < _adminReportPaginationObject.limit) {
          _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
            reachedMaxPages: true,
          );
        }
        loadingAdminReports = false;
        emit(GetAdminReportSuccessState());
      },
    );
  }
  /////////////////////////////////////////////////////////////////////////////////////

  PaginationObject get adminReportPaginationObject =>
      _adminReportPaginationObject;

  /* -------------------------------------------------------------------------- */
  /*                            Get Payment Types                               */
  /* -------------------------------------------------------------------------- */
  List<PaymentMethod> paymentTypes = [];
  getPaymentTypes(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    return (await instance<PaymentMethodsUseCase>().execute(null)).fold(
      (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        context.pop();
      },
      (result) {
        PopupsManager.dismiss();
        paymentTypes.clear();
        paymentTypes.addAll(result);
      },
    );
  }

/* -------------------------------------------------------------------------- */
/*                               Get Admin Report                             */
/* -------------------------------------------------------------------------- */
  bool loadingAdminReports = false;
  PaginationObject _adminReportPaginationObject = PaginationObject(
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

  List<AdminReport> adminReports = [];

  getAdminReport() async {
    if (loadingAdminReports) return;

    // Increment the page in the pagination object
    if (_adminReportPaginationObject.reachedMaxPages) return;
    _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
      currentPage: _adminReportPaginationObject.currentPage + 1,
    );

    loadingAdminReports = true;
    emit(GetAdminReportLoadingState());

    final input = AdminReportUseCaseInputs(
      page: _adminReportPaginationObject.currentPage,
      limit: _adminReportPaginationObject.limit,
      fromDate: fromDate,
      toDate: toDate,
      branch: branch.id,
      keyword: _adminReportPaginationObject.filterText,
    );

    (await instance<AdminReportUseCase>().execute(input)).fold(
      (failure) {
        loadingAdminReports = false;
        emit(GetAdminReportErrorState());
      },
      (result) {
        if (result.items.isNotEmpty) {
          // تأكد من عدم إعادة تعيين البيانات القديمة وإضافة الجديدة فقط
          final newItems = result.items
              .where((item) => !adminReports.contains(item))
              .toList();

          adminReports.addAll(newItems);
        }

        if (result.items.length < _adminReportPaginationObject.limit) {
          _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
            reachedMaxPages: true,
          );
        }

        loadingAdminReports = false;
        emit(GetAdminReportSuccessState());
      },
    );
  }

  late DateTime fromDate = _appCubit.cachedStartDate != null
      ? _appCubit.cachedStartDate!
      : DateTime.now().subtract(const Duration(days: 30));
  late DateTime toDate = _appCubit.cachedEndDate != null
      ? _appCubit.cachedEndDate!
      : DateTime.now().add(const Duration(days: 7));

  updateStartDate(DateTime value, int screenIndex) {
    fromDate = value;

    onUpdateDate(screenIndex);
  }

  updateEndDate(DateTime value, int screenIndex) {
    toDate = value;
    onUpdateDate(screenIndex);
  }

  onUpdateDate(int screenIndex) async {
    _appCubit.cachedStartDate = fromDate;
    _appCubit.cachedEndDate = toDate;
    adminReports.clear();
    _adminReportPaginationObject = _adminReportPaginationObject.copyWith(
      reachedMaxPages: false,
      currentPage: 0,
    );

    screenIndex == 0
        ? await getAdminReport()
        : screenIndex == 1
            ? await getPaymentGetawayReport()
            : await getServicesReport();
    emit(AnalysisHomeInitState());
  }

  getOrdersByEmployee(String empId) async {
    emit(GetOrdersLoadingState());
    if (loadingOrders) return;
    loadingOrders = true;
    final input = OrdersByEmployeeUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate,
      empId: empId,
    );

    (await _ordersByEmployeeUseCase.execute(input)).fold(
      (failure) {
        debugPrint("Error fetching orders: ${failure.message}");
        loadingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        loadingOrders = false;
        availableOrders.clear();
        availableOrders.addAll(result.items);
        emit(GetOrdersSuccessState());
      },
    );
  }

  getPaymentGetawayReport({String? filterText}) async {
    emit(GetPaymentGetawayReportLoadingState());
    if (loadingPaymentGetaway) return;
    loadingPaymentGetaway = true;

    final input = PaymentGetawayUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate,
      branch: branch.id,
      keyword: filterText,
    );
    (await _paymentGetawayReportUseCase.execute(input)).fold(
      (failure) {
        emit(GetPaymentGetawayReportErrorState());
      },
      (result) {
        loadingPaymentGetaway = false;
        availablePaymentGetaway.clear();
        availablePaymentGetaway.addAll(result.items);

        emit(GetPaymentGetawayReportSuccessState());
      },
    );
  }

  getServicesReport({
    String? filterText,
  }) async {
    emit(GetServicesReportLoadingState());
    if (loadingServices) return;
    loadingOrders = true;
    final input = PaginationRequest(
      limit: 1000,
      page: 1,
      keyword: filterText,
      fromDate: fromDate.toString(),
      toDate: toDate.toString(),
    );

    (await _servicesReportUseCase.execute(input)).fold(
      (failure) {
        emit(GetServicesReportErrorState());
      },
      (result) {
        loadingServices = false;
        availableServices.clear();
        availableServices.addAll(result.items);

        emit(GetServicesReportSuccessState());
      },
    );
  }

  getAdminReportExcel(
    BuildContext context,
    bool isPdf,
  ) async {
    final input = PaginationRequest(
      limit: 100,
      page: 1,
      branch: branch.id,
      keyword: _adminReportPaginationObject.filterText,
      fromDate: fromDate.toString(),
      toDate: toDate.toString(),
      file: isPdf ? 'pdf' : 'excel',
    );

    (await _backendRepository.getAdminReportExcel(input)).fold(
      (failure) {},
      (result) async {
        isPdf
            ? Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => HtmlToPdfExample(
                      pdf: result.url,
                    )))
            : await launchUrl(Uri.parse(result.url));
      },
    );
  }

  PaginationObject _excelHistoryPaginationObject = PaginationObject(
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

  bool loadingExcelHistory = false;
  List<ExcelHistory> excelHistory = [];

  getAdminReportExcelHistory() async {
    if (loadingExcelHistory || _excelHistoryPaginationObject.reachedMaxPages) {
      return;
    }

    // Increment the page in the pagination object
    _excelHistoryPaginationObject = _excelHistoryPaginationObject.copyWith(
      currentPage: _excelHistoryPaginationObject.currentPage + 1,
    );

    loadingExcelHistory = true;
    emit(GetAdminReportExcelHistoryLoadingState());

    final input = PaginationRequest(
      page: _excelHistoryPaginationObject.currentPage,
      limit: _excelHistoryPaginationObject.limit,
      fromDate: fromDate.toString(),
      toDate: toDate.toString(),
    );

    (await _backendRepository.getAdminReportExcelHistory(input)).fold(
      (failure) {
        loadingExcelHistory = false;
        emit(GetAdminReportExcelHistoryErrorState());
      },
      (result) {
        if (result.items.length < _excelHistoryPaginationObject.limit) {
          _excelHistoryPaginationObject =
              _excelHistoryPaginationObject.copyWith(
            reachedMaxPages: true,
          );
        }
        debugPrint(result.items.toString());
        excelHistory.addAll(result.items);
        loadingExcelHistory = false;
        emit(GetAdminReportExcelHistorySuccessState());
      },
    );
  }

  String? filterTextServices;
  getServicesReportExcel(
    BuildContext context,
    bool isPdf, {
    String? filterText,
  }) async {
    final input = PaginationRequest(
      limit: 100,
      page: 1,
      fromDate: fromDate.toString(),
      toDate: toDate.toString(),
      branch: branch.id,
      keyword: filterTextServices ?? filterText,
      file: isPdf ? 'pdf' : 'excel',
    );

    (await _backendRepository.getServicesReportExcel(input)).fold(
      (failure) {},
      (result) async {
        isPdf
            ? Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => HtmlToPdfExample(
                      pdf: result.url,
                    )))
            : await launchUrl(Uri.parse(result.url));
      },
    );
  }

  String? filterTextPayment;

  getPaymentGetawayReportExcel(
    BuildContext context,
    bool isPdf, {
    String? filterText,
  }) async {
    final input = PaginationRequest(
        limit: 100,
        page: 1,
        fromDate: fromDate.toString(),
        toDate: toDate.toString(),
        branch: branch.id,
        keyword: filterTextPayment ?? filterText,
        file: isPdf ? 'pdf' : 'excel');

    (await _backendRepository.getPaymentGetawayReportExcel(input)).fold(
      (failure) {},
      (result) async {
        isPdf
            ? Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => HtmlToPdfExample(
                      pdf: result.url,
                    )))
            : await launchUrl(Uri.parse(result.url));
      },
    );
  }
}
