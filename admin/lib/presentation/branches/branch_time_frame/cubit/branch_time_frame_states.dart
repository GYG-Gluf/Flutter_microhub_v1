abstract class BranchTimeFrameStates {}

class BranchTimeFrameInitState extends BranchTimeFrameStates {}

class SelectDayState extends BranchTimeFrameStates {}

class SelectPeriodState extends BranchTimeFrameStates {}

class RemovePeriodState extends BranchTimeFrameStates {}

class SaveDayLoadingState extends BranchTimeFrameStates {}

class SaveDayErrorState extends BranchTimeFrameStates {}

class SaveDaySuccessState extends BranchTimeFrameStates {}

class InitFramesLoadingState extends BranchTimeFrameStates {}
class InitFramesErrorState extends BranchTimeFrameStates {}
class InitFramesSuccessState extends BranchTimeFrameStates {}
