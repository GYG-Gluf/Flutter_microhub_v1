abstract class OrdersStates {}

class OrdersInitState extends OrdersStates {}

class GetOrdersLoadingState extends OrdersStates {}
class GetOrdersErrorState extends OrdersStates {}
class GetOrdersSuccessState extends OrdersStates {}

class SelectBranchState extends OrdersStates {}

class GetBranchesLoadingState extends OrdersStates {}

class GetBranchesErrorState extends OrdersStates {}

class GetBranchesSuccessState extends OrdersStates {}
class PopOrderState extends OrdersStates {}
