abstract class CreateReservationStates {}

class CreateReservationInitState extends CreateReservationStates {}
class OnChangePhoneState extends CreateReservationStates {}

class GetServicesLoadingState extends CreateReservationStates {}
class GetServicesErrorState extends CreateReservationStates {}
class GetServicesSuccessState extends CreateReservationStates {}
class GetGiftCouponSuccessState extends CreateReservationStates {}

class GetCustomerLoadingState extends CreateReservationStates {}
class GetCustomerErrorState extends CreateReservationStates {}
class GetCustomerSuccessState extends CreateReservationStates {}

class CreateCustomerLoadingState extends CreateReservationStates {}
class CreateCustomerErrorState extends CreateReservationStates {}
class CreateCustomerSuccessState extends CreateReservationStates {}
class SelectRootoshState extends CreateReservationStates {}

class PaymentTypesLoadingState extends CreateReservationStates {}
class PaymentTypesErrorState extends CreateReservationStates {}
class PaymentTypesSuccessState extends CreateReservationStates {}

class GetNearestSlotLoadingState extends CreateReservationStates {}
class GetNearestSlotErrorState extends CreateReservationStates {}
class GetNearestSlotSuccessState extends CreateReservationStates {}

class GetBranchesLoadingState extends CreateReservationStates {}
class GetBranchesErrorState extends CreateReservationStates {}
class GetBranchesSuccessState extends CreateReservationStates {}

class SelectServicesState extends CreateReservationStates {}
class SelectBranchState extends CreateReservationStates {}

class CalcServicesCostState extends CreateReservationStates {}

class CalcServicesDurationState extends CreateReservationStates {}
class SelectPaymentMethodState extends CreateReservationStates {}

class SelectBirthDateState extends CreateReservationStates {}

class SelectDateState extends CreateReservationStates {}

class SelectTimeState extends CreateReservationStates {}

class PickDepositState extends CreateReservationStates {}
class SwitchSharableOfferServiceState extends CreateReservationStates {}


class ChangeStepState extends CreateReservationStates {}

class SelectColorState extends CreateReservationStates {}