import 'package:easybook/app/constants.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/offers/active_offers_usecase.dart';
import '../../../../domain/usecases/backend/offers/offers_usecase.dart';
import '../../../../domain/usecases/backend/sharable_offers/active_offers_usecase.dart';
import 'select_offer_states.dart';

class SelectSharableOfferCubit extends Cubit<SelectSharableOfferStates> {
  SelectSharableOfferCubit(
    this._offersUseCase,
    this.branch,
    this.onSelectSharableOffer,
  ) : super(SelectOfferInitState());
  static SelectSharableOfferCubit get(context) => BlocProvider.of(context);
  final ActiveSharableOffersUseCase _offersUseCase;
  final Branch branch;
  final Function(Offer) onSelectSharableOffer;

  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<Offer> availableSelectSharableOffer = [];

  getSelectSharableOffer() async {
    // if (_paginationObject.reachedMaxPages) return;
    availableSelectSharableOffer.clear();
    isLoading = true;
    emit(SelectOfferLoadingState());

    (await _offersUseCase.execute(branch.id)).fold(
      (failure) {
        isLoading = false;
        emit(SelectOfferErrorState());
      },
      (result) {
        availableSelectSharableOffer.addAll(result);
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
