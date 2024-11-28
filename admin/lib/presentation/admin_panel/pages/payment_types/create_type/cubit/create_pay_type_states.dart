abstract class CreatePaymentTypeStates {}

class CreatePaymentTypeInitState extends CreatePaymentTypeStates {}

class CreatePaymentTypeLoadingState extends CreatePaymentTypeStates {}
class CreatePaymentTypeErrorState extends CreatePaymentTypeStates {}
class CreatePaymentTypeSuccessState extends CreatePaymentTypeStates {}

class PickIconState extends CreatePaymentTypeStates {}
