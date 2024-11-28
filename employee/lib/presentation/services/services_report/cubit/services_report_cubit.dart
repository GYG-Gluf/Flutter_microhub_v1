import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/usecases/backend/reports/services_report_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'services_report_states.dart';

class ServicesReportCubit extends Cubit<ServicesReportStates> {
  ServicesReportCubit(this._reportUseCase) : super(ServicesReportInitState());
  static ServicesReportCubit get(context) => BlocProvider.of(context);
  final ServicesReportUseCase _reportUseCase;

  /* -------------------------------------------------------------------------- */
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingReport = false;
  SystemServicesReport? report;
  getReport() {
    loadingReport = true;
    emit(ReportLoadingState());
    _reportUseCase.execute(null).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingReport = false;
              emit(ReportErrorState());
            },
            (report) {
              report = report;
              loadingReport = false;
              emit(ReportSuccessState());
            },
          ),
        );
  }
}
