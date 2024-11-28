abstract class PaymentTypesStates {}

class PaymentTypesInitState extends PaymentTypesStates {}

class PaymentTypesLoadingState extends PaymentTypesStates {}

class PaymentTypesErrorState extends PaymentTypesStates {}

class PaymentTypesSuccessState extends PaymentTypesStates {}

class OnAddTypeState extends PaymentTypesStates {}

class OnRemoveTypeState extends PaymentTypesStates {}

class OnEditTypeState extends PaymentTypesStates {}
