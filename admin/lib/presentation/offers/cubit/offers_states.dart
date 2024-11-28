abstract class OffersStates{}


class OffersInitState extends OffersStates{}

class OffersLoadingState extends OffersStates{}
class OffersErrorState extends OffersStates{}
class OffersSuccessState extends OffersStates{}

class AddOfferState extends OffersStates{}
class RemoveOfferState extends OffersStates{}
class EditOfferState extends OffersStates{}
class SwitchActiveState extends OffersStates{}

class GetReportLoadingState extends OffersStates{}
class GetReportErrorState extends OffersStates{}
class GetReportSuccessState extends OffersStates{}