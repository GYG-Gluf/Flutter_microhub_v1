import 'package:easybook/app/constants.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/offers/active_offers_usecase.dart';
import '../../../../domain/usecases/backend/offers/offers_usecase.dart';
import 'select_offer_states.dart';

class SelectOfferCubit extends Cubit<SelectOfferStates> {
  SelectOfferCubit(
    this._offersUseCase,
    this.branch,
    this.onSelectOffer,
  ) : super(SelectOfferInitState());
  static SelectOfferCubit get(context) => BlocProvider.of(context);
  final ActiveOffersUseCase _offersUseCase;
  final Branch branch;
  final Function(Offer) onSelectOffer;

  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<Offer> availableSelectOffer = [];

  getSelectOffer() async {
    // if (_paginationObject.reachedMaxPages) return;
    availableSelectOffer.clear();
    isLoading = true;
    emit(SelectOfferLoadingState());

    (await _offersUseCase.execute(branch.id)).fold(
      (failure) {
        isLoading = false;
        emit(SelectOfferErrorState());
      },
      (result) {
        availableSelectOffer.addAll(result);
        isLoading = false;
        emit(SelectOfferSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Selected Offer                               */
  /* -------------------------------------------------------------------------- */
  Offer? selectedOffer;
  switchOfferSelection(Offer? offer) {
    if (selectedOffer?.id == offer?.id) {
      selectedOffer = null;
    } else {
      selectedOffer = offer;
    }
    emit(SelectOfferState());
  }
}
