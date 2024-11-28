abstract class EmployeeDetailsStates{}

class EmployeeDetailsInitState extends EmployeeDetailsStates{}
class UpdateEmployeeDetailsState extends EmployeeDetailsStates{}

class GetReportLoadingState extends EmployeeDetailsStates{}
class GetReportErrorState extends EmployeeDetailsStates{}
class GetReportSuccessState extends EmployeeDetailsStates{}

class ReviewsLoadingState extends EmployeeDetailsStates{}
class ReviewsErrorState extends EmployeeDetailsStates{}
class ReviewsSuccessState extends EmployeeDetailsStates{}