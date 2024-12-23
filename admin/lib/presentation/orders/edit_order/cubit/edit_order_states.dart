abstract class EditOrderStates {}

class EditOrderInitState extends EditOrderStates {}

class GetEmployeesLoadingState extends EditOrderStates {}

class GetEmployeesErrorState extends EditOrderStates {}

class GetEmployeesSuccessState extends EditOrderStates {}

class ChangeOrderStatusLoadingState extends EditOrderStates {}

class ChangeOrderStatusErrorState extends EditOrderStates {}

class ChangeOrderStatusSuccessState extends EditOrderStates {}

class ChangePaymentStatusLoadingState extends EditOrderStates {}

class ChangePaymentStatusErrorState extends EditOrderStates {}

class ChangePaymentStatusSuccessState extends EditOrderStates {}

class UpdateOrderState extends EditOrderStates {}

class ChangePaymentMethodLoadingState extends EditOrderStates {}

class ChangePaymentMethodErrorState extends EditOrderStates {}

class ChangePaymentMethodSuccessState extends EditOrderStates {}

class ChangeDateState extends EditOrderStates {}

class ChangeTimeState extends EditOrderStates {}
class ChnageBranchState extends EditOrderStates {}


class GetNearestSlotLoadingState  extends EditOrderStates {}
class GetNearestSlotErrorState  extends EditOrderStates {}
class GetNearestSlotSuccessState  extends EditOrderStates {}


class GetBranchesLoadingState  extends EditOrderStates {}
class GetBranchesErrorState  extends EditOrderStates {}
class GetBranchesSuccessState  extends EditOrderStates {}
class SelectDateState  extends EditOrderStates {}
class SelectTimeState  extends EditOrderStates {}