import 'package:easybook/presentation/resources/language_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/rootosh/rootosh_usecase.dart';
import '../../../../domain/usecases/backend/rootosh/service_rootosh_usecase.dart';
import '../../../../domain/usecases/backend/services/available_services_usecase.dart';
import 'rootosh_states.dart';

class ServiceRootoshCubit extends Cubit<ServiceRootoshStates> {
  ServiceRootoshCubit(
    this.service,
    this._servicesUseCase,
  ) : super(ServiceRootoshInitState());
  static ServiceRootoshCubit get(context) => BlocProvider.of(context);
  final SystemService service;
  final ServiceRootoshUseCase _servicesUseCase;

  /* -------------------------------------------------------------------------- */
  /*                             Avvailable ServiceRootosh                            */
  /* -------------------------------------------------------------------------- */
  bool loadingServiceRootosh = false;
  List<Rootosh> availableServiceRootosh = [];
  getServiceRootosh() async {
    loadingServiceRootosh = true;
    emit(GetRootoshLoadingState());
   
    (await _servicesUseCase.execute(service.id)).fold(
      (failure) {
        loadingServiceRootosh = false;
        emit(GetRootoshErrorState());
      },
      (result) {
        availableServiceRootosh.addAll(result);
        loadingServiceRootosh = false;
        emit(GetRootoshSuccessState());
      },
    );
  }

  onCreateServiceRootosh(Rootosh s) {
    availableServiceRootosh.insert(0, s);
    emit(AddServiceState());
  }

  onEditServiceRootosh(Rootosh s) {
    for (int i = 0; i < availableServiceRootosh.length; i++) {
      if (availableServiceRootosh[i].id == s.id) {
        availableServiceRootosh[i] = s;
        emit(EditServiceState());
        break;
      }
    }
  }
}
