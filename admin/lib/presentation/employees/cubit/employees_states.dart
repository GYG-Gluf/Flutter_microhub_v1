abstract class EmployeesStates{}

class EmployeesInitState extends EmployeesStates{}


class GetEmployeesLoadingState extends EmployeesStates {}
class GetEmployeesErrorState extends EmployeesStates {}
class GetEmployeesSuccessState extends EmployeesStates {}


class GetBranchesLoadingState extends EmployeesStates {}
class GetBranchesErrorState extends EmployeesStates {}
class GetBranchesSuccessState extends EmployeesStates {}

class SelectBranchState extends EmployeesStates {}