import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/reports/services_report_usecase.dart';
import '../../../domain/usecases/backend/services/available_services_usecase.dart';
import '../../../domain/usecases/backend/services/delete_service_usecase.dart';
import '../../../domain/usecases/backend/services/update_service_active_usecase.dart';
import '../../resources/helpers.dart';
import '../../resources/popups_manager.dart';
import 'services_states.dart';

class ServicesCubit extends Cubit<ServicesStates> {
  ServicesCubit(
    this._servicesUseCase,
    this._servicesReportUseCase,
    this._deleteServiceUseCase,
    this._updateServiceActiveUseCase,
  ) : super(ServicesInitState());
  static ServicesCubit get(context) => BlocProvider.of(context);
  final SystemServicesUseCase _servicesUseCase;
  final ServicesReportUseCase _servicesReportUseCase;
  final DeleteServiceUseCase _deleteServiceUseCase;
  final UpdateServiceActiveUseCase _updateServiceActiveUseCase;

  /* -------------------------------------------------------------------------- */
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  SystemServicesReport? servicesReport;
  getReport() {
    loadingRepoort = true;
    emit(GetReportLoadingState());
    _servicesReportUseCase.execute(null).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingRepoort = false;
              emit(GetReportErrorState());
            },
            (report) {
              loadingRepoort = false;
              servicesReport = report;
              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Avvailable Services                            */
  /* -------------------------------------------------------------------------- */
  bool loadingServices = false;
  List<SystemService> availableServices = [];
  getServices() async {
    loadingServices = true;
    availableServices.clear();
    emit(GetServicesLoadingState());
    final input = ServicesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: "english_Name",
      order: SortType.DESC,
    );

    (await _servicesUseCase.execute(input)).fold(
      (failure) {
        loadingServices = false;
        emit(GetServicesErrorState());
      },
      (result) {
        availableServices.addAll(result.items);
        loadingServices = false;
        emit(GetServicesSuccessState());
      },
    );
  }

  onCreateService(SystemService s) {
    getServices();
    getReport();
  }

  onEditService(SystemService s) {
    for (int i = 0; i < availableServices.length; i++) {
      if (availableServices[i].id == s.id) {
        availableServices[i] = s;
        emit(EditServiceState());
        break;
      }
    }
    getReport();
  }

  /* -------------------------------------------------------------------------- */
  /*                           Delete & Toggle Active                           */
  /* -------------------------------------------------------------------------- */
  onDeleteService(BuildContext context, SystemService service) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من حذف هذه الخدمة؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteServiceUseCase.execute(service.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            availableServices.removeWhere((s) => s.id == service.id);
            emit(GetServicesSuccessState());
            getReport();
          },
        );
      },
    );
  }

  onToggleServiceActive(SystemService service, bool isActive) async {
    PopupsManager.showLoadingDialog();
    final input = UpdateServiceActiveUseCaseInputs(
      id: service.id,
      isActive: isActive,
    );
    (await _updateServiceActiveUseCase.execute(input)).fold(
      (failure) {
        PopupsManager.dismiss();
        PopupsManager.showExceptionDialog(failure.message);
      },
      (_) {
        PopupsManager.dismiss();
        final index = availableServices.indexWhere((s) => s.id == service.id);
        if (index != -1) {
          availableServices[index].isActive = isActive;
          emit(GetServicesSuccessState());
        }
      },
    );
  }

  // /* -------------------------------------------------------------------------- */
  // /*                                   Rootosh                                  */
  // /* -------------------------------------------------------------------------- */
  // bool loadingRootoshs = false;
  // List<Rootosh> availableRootoshs = [];
  // getRootoshs() async {
  //   loadingRootoshs = true;
  //   emit(GetRootoshsLoadingState());
  //   final input = RootoshsUseCaseInputs(
  //     page: 1,
  //     limit: 1000,
  //     sortBy: "english_Name",
  //     order: SortType.DESC,
  //   );

  //   (await _rootoshsUseCase.execute(input)).fold(
  //     (failure) {
  //       loadingRootoshs = false;
  //       emit(GetRootoshsErrorState());
  //     },
  //     (result) {
  //       availableRootoshs.addAll(result.items);
  //       loadingRootoshs = false;
  //       emit(GetRootoshsSuccessState());
  //     },
  //   );
  // }

  // onCreateRootosh(Rootosh s) {
  //   availableRootoshs.insert(0, s);
  //   emit(AddRootoshState());
  // }

  // onEditRootosh(Rootosh s) {
  //   for (int i = 0; i < availableRootoshs.length; i++) {
  //     if (availableRootoshs[i].id == s.id) {
  //       availableRootoshs[i] = s;
  //       emit(EditRootoshState());
  //       break;
  //     }
  //   }
  // }
}
