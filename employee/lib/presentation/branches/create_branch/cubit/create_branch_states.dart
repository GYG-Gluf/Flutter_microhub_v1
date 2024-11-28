abstract class CreateBranchStates {}

class CreateBranchInitState extends CreateBranchStates {}

class CreateBranchLoadingState extends CreateBranchStates {}
class CreateBranchErrorState extends CreateBranchStates {}
class CreateBranchSuccessState extends CreateBranchStates {}

class PickIconState extends CreateBranchStates {}
