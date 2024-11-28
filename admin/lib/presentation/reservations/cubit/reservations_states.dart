abstract class ReservationsStates{}

class ReservationsInitState extends ReservationsStates{}

class GetReservationsLoadingState extends ReservationsStates{}
class GetReservationsErrorState extends ReservationsStates{}
class GetReservationsSuccessState extends ReservationsStates{}

class SelectBranchState extends ReservationsStates{}
class RefreshViewState extends ReservationsStates{}

class GetBranchesLoadingState extends ReservationsStates{}
class GetBranchesErrorState extends ReservationsStates{}
class GetBranchesSuccessState extends ReservationsStates{}