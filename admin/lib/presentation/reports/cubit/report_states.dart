abstract class ReportStates {}

class AnalysisHomeInitState extends ReportStates {}

class GetAdminReportLoadingState extends ReportStates {}

class GetAdminReportErrorState extends ReportStates {
  final String message;
  GetAdminReportErrorState({this.message = 'An error occurred'});
}

class GetAdminReportSuccessState extends ReportStates {}

class ChangeBranchState extends ReportStates {}

class GetBranchesLoadingState extends ReportStates {}

class GetBranchesErrorState extends ReportStates {}

class GetBranchesSuccessState extends ReportStates {}

class GetOrdersLoadingState extends ReportStates {}

class GetOrdersErrorState extends ReportStates {}

class GetOrdersSuccessState extends ReportStates {}

class GetPaymentGetawayReportLoadingState extends ReportStates {}

class GetPaymentGetawayReportErrorState extends ReportStates {}

class GetPaymentGetawayReportSuccessState extends ReportStates {}

class GetServicesReportLoadingState extends ReportStates {}

class GetServicesReportSuccessState extends ReportStates {}

class GetServicesReportErrorState extends ReportStates {}

class GetAdminReportExcelHistoryLoadingState extends ReportStates {}

class GetAdminReportExcelHistoryErrorState extends ReportStates {}

class GetAdminReportExcelHistorySuccessState extends ReportStates {}