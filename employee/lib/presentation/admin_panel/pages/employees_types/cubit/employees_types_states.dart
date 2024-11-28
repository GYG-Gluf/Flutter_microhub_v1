abstract class EmployeeTypesStates{}


class EmployeeTypesInitState extends EmployeeTypesStates{}

class EmployeeTypesLoadingState extends EmployeeTypesStates{}
class EmployeeTypesErrorState extends EmployeeTypesStates{}
class EmployeeTypesSuccessState extends EmployeeTypesStates{}

class OnAddTypeState extends EmployeeTypesStates{}
class OnRemoveTypeState extends EmployeeTypesStates{}
class OnEditTypeState extends EmployeeTypesStates{}