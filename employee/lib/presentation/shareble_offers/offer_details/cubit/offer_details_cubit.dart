import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'offer_details_states.dart';

class SharableOfferDetailsCubit extends Cubit<SharableOfferDetailsStates> {
  SharableOfferDetailsCubit(
      this.offer, this.onEditOffer, this.switchOfferActive, this.onDeleteOffer)
      : super(OfferDetailsInitState());
  static SharableOfferDetailsCubit get(context) => BlocProvider.of(context);
  final Offer offer;
  final Function(Offer) switchOfferActive;
  final Function(Offer) onEditOffer;
  final Function(BuildContext, Offer) onDeleteOffer;

  /* -------------------------------------------------------------------------- */
  /*                                Switch Active                               */
  /* -------------------------------------------------------------------------- */
  switchActive() {
    switchOfferActive(offer);
    emit(SwitchActiveState());
  }

  deleteOffer(BuildContext context) {
    onDeleteOffer(context, offer);
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Edit Offer                                 */
  /* -------------------------------------------------------------------------- */
  editOffer(Offer updated) {
    onEditOffer.call(updated);
    emit(UpdateOfferState());
  }
}
