abstract class ServicesStates{}

class ServicesInitState extends ServicesStates{}


class GetServicesLoadingState extends ServicesStates {}
class GetServicesErrorState extends ServicesStates {}
class GetServicesSuccessState extends ServicesStates {}

class AddServiceState extends ServicesStates {}
class EditServiceState extends ServicesStates {}


class GetRootoshsLoadingState extends ServicesStates {}
class GetRootoshsErrorState extends ServicesStates {}
class GetRootoshsSuccessState extends ServicesStates {}

class GetReportLoadingState extends ServicesStates {}
class GetReportErrorState extends ServicesStates {}
class GetReportSuccessState extends ServicesStates {}

class AddRootoshState extends ServicesStates {}
class EditRootoshState extends ServicesStates {}