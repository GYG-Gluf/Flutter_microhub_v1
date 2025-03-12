import '../../../../domain/models/backend_models.dart';

abstract class OfferDetailsStates{}

class OfferDetailsInitState extends OfferDetailsStates{}


class SwitchActiveState extends OfferDetailsStates{}
class DeleteOfferState extends OfferDetailsStates{}
class UpdateOfferState extends OfferDetailsStates{}
