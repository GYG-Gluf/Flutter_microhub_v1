abstract class BranchCalendarStates {}

class BranchCalendarInitState extends BranchCalendarStates {}

class ChangeCalendarTimeState extends BranchCalendarStates {}

class BranchCalendarLoadingState extends BranchCalendarStates {}

class BranchCalendarErrorState extends BranchCalendarStates {}

class BranchCalendarSuccessState extends BranchCalendarStates {}

class ChangeBranchState extends BranchCalendarStates {}
class GetBranchesLoadingState extends BranchCalendarStates {}
class GetBranchesErrorState extends BranchCalendarStates {}
class GetBranchesSuccessState extends BranchCalendarStates {}
