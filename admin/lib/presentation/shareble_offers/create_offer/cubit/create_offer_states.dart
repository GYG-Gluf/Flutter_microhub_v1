abstract class CreateSharableOfferStates {}

class CreateOfferInitState extends CreateSharableOfferStates {}

class CreateOfferLoadingState extends CreateSharableOfferStates {}
class CreateOfferErrorState extends CreateSharableOfferStates {}
class CreateOfferSuccessState extends CreateSharableOfferStates {}

class GetBranchesLoadingState extends CreateSharableOfferStates {}
class GetBranchesErrorState extends CreateSharableOfferStates {}
class GetBranchesSuccessState extends CreateSharableOfferStates {}

class GetServicesLoadingState extends CreateSharableOfferStates {}
class GetServicesErrorState extends CreateSharableOfferStates {}
class GetServicesSuccessState extends CreateSharableOfferStates {}

class SelectBranchesState extends CreateSharableOfferStates {}
class RemoveBranchesState extends CreateSharableOfferStates {}

class SelectServicesState extends CreateSharableOfferStates {}
class RemoveServiceState extends CreateSharableOfferStates {}

class SetPercentageState extends CreateSharableOfferStates {}
class UpdatePricesState extends CreateSharableOfferStates {}
