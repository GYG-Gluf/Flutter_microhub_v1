import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../domain/models/backend_models.dart';
import '../../../../../domain/usecases/backend/payment_methods/get_payment_method_usecase.dart';
import '../../../../resources/popups_manager.dart';
import 'pay_types_states.dart';

class PaymentsTypesCubit extends Cubit<PaymentTypesStates> {
  PaymentsTypesCubit(this._paymentMethodsUseCase)
      : super(PaymentTypesInitState());
  static PaymentsTypesCubit get(context) => BlocProvider.of(context);
  final PaymentMethodsUseCase _paymentMethodsUseCase;

  /* -------------------------------------------------------------------------- */
  /*                             Get Payment Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<PaymentMethod> paymentTypes = [];
  getPaymentTypes(BuildContext context) async {
    isLoading = true;
    emit(PaymentTypesLoadingState());
    (await _paymentMethodsUseCase.execute(null)).fold(
      (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        context.pop();
      },
      (result) {
        paymentTypes.clear();
        paymentTypes.addAll(result);
        isLoading = false;
        emit(PaymentTypesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 On Add type                                */
  /* -------------------------------------------------------------------------- */
  onAddMethod(PaymentMethod type) {
    paymentTypes.add(type);
    emit(OnAddTypeState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                   On Edit                                  */
  /* -------------------------------------------------------------------------- */
  onEditMethod(PaymentMethod type) {
    final currentType = paymentTypes.firstWhere((item) => item.id == type.id);
    currentType.arName = type.arName;
    currentType.enName = type.enName;
    currentType.image = type.image;
    emit(OnAddTypeState());
  }

  onDeleteMethod(PaymentMethod type) {
    paymentTypes.remove(type);
    emit(OnRemoveTypeState());
  }
}
