abstract class UpdateEmployeeStates {}

class UpdateEmployeeInitState extends UpdateEmployeeStates {}

class UpdateEmployeeLoadingState extends UpdateEmployeeStates {}

class UpdateEmployeeErrorState extends UpdateEmployeeStates {}

class UpdateEmployeeSuccessState extends UpdateEmployeeStates {}

class GetBranchesLoadingState extends UpdateEmployeeStates {}

class GetBranchesErrorState extends UpdateEmployeeStates {}

class GetBranchesSuccessState extends UpdateEmployeeStates {}

class GetEmployeeTypesLoadingState extends UpdateEmployeeStates {}

class GetEmployeeTypesErrorState extends UpdateEmployeeStates {}

class GetEmployeeTypesSuccessState extends UpdateEmployeeStates {}

class GetEmployeePositionsLoadingState extends UpdateEmployeeStates {}

class GetEmployeePositionsErrorState extends UpdateEmployeeStates {}

class GetEmployeePositionsSuccessState extends UpdateEmployeeStates {}

class PickIconState extends UpdateEmployeeStates {}

class ChangeBranchState extends UpdateEmployeeStates {}

class ChangeEmployeeTypeState extends UpdateEmployeeStates {}

class ChangeEmployeePositionState extends UpdateEmployeeStates {}

class ChangeWorkingHoursState extends UpdateEmployeeStates {}
