abstract class CreateOfferStates {}

class CreateOfferInitState extends CreateOfferStates {}

class CreateOfferLoadingState extends CreateOfferStates {}
class CreateOfferErrorState extends CreateOfferStates {}
class CreateOfferSuccessState extends CreateOfferStates {}

class GetBranchesLoadingState extends CreateOfferStates {}
class GetBranchesErrorState extends CreateOfferStates {}
class GetBranchesSuccessState extends CreateOfferStates {}

class GetServicesLoadingState extends CreateOfferStates {}
class GetServicesErrorState extends CreateOfferStates {}
class GetServicesSuccessState extends CreateOfferStates {}

class SelectBranchesState extends CreateOfferStates {}
class RemoveBranchesState extends CreateOfferStates {}

class SelectServicesState extends CreateOfferStates {}
class RemoveServiceState extends CreateOfferStates {}

class SetPercentageState extends CreateOfferStates {}

class UpdatePricesState extends CreateOfferStates {}
