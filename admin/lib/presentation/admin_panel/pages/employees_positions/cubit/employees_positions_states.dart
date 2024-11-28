abstract class EmployeePositionsStates {}

class EmployeePositionsInitState extends EmployeePositionsStates {}

class EmployeePositionsLoadingState extends EmployeePositionsStates {}

class EmployeePositionsErrorState extends EmployeePositionsStates {}

class EmployeePositionsSuccessState extends EmployeePositionsStates {}

class OnAddpositionState extends EmployeePositionsStates {}

class OnRemovePositionState extends EmployeePositionsStates {}

class OnEditPositionState extends EmployeePositionsStates {}
