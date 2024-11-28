abstract class CreateEmployeeStates {}

class CreateEmployeeInitState extends CreateEmployeeStates {}

class CreateEmployeeLoadingState extends CreateEmployeeStates {}
class CreateEmployeeErrorState extends CreateEmployeeStates {}
class CreateEmployeeSuccessState extends CreateEmployeeStates {}

class GetBranchesLoadingState extends CreateEmployeeStates {}
class GetBranchesErrorState extends CreateEmployeeStates {}
class GetBranchesSuccessState extends CreateEmployeeStates {}

class GetEmployeeTypesLoadingState extends CreateEmployeeStates {}
class GetEmployeeTypesErrorState extends CreateEmployeeStates {}
class GetEmployeeTypesSuccessState extends CreateEmployeeStates {}

class GetEmployeePositionsLoadingState extends CreateEmployeeStates {}
class GetEmployeePositionsErrorState extends CreateEmployeeStates {}
class GetEmployeePositionsSuccessState extends CreateEmployeeStates {}

class PickIconState extends CreateEmployeeStates {}
class ChangeBranchState extends CreateEmployeeStates {}
class ChangeEmployeeTypeState extends CreateEmployeeStates {}
class ChangeEmployeePositionState extends CreateEmployeeStates {}
class ChangeWorkingHoursState extends CreateEmployeeStates {}
