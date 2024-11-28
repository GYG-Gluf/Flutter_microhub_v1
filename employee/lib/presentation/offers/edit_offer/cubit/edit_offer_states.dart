abstract class EditOfferStates {}

class EditOfferInitState extends EditOfferStates {}

class EditOfferLoadingState extends EditOfferStates {}

class EditOfferErrorState extends EditOfferStates {}

class EditOfferSuccessState extends EditOfferStates {}

class GetBranchesLoadingState extends EditOfferStates {}

class GetBranchesErrorState extends EditOfferStates {}

class GetBranchesSuccessState extends EditOfferStates {}

class GetServicesLoadingState extends EditOfferStates {}

class GetServicesErrorState extends EditOfferStates {}

class GetServicesSuccessState extends EditOfferStates {}

class SelectBranchesState extends EditOfferStates {}

class RemoveBranchesState extends EditOfferStates {}

class SelectServicesState extends EditOfferStates {}

class RemoveServiceState extends EditOfferStates {}

class SetPercentageState extends EditOfferStates {}

class UpdatePricesState extends EditOfferStates {}
