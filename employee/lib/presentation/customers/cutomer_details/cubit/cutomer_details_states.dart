abstract class CustomerDetailsStates {}

class CutomerDetailsInitState extends CustomerDetailsStates {}

class GetReservationsLoadingState extends CustomerDetailsStates {}
class GetReservationsErrorState extends CustomerDetailsStates {}
class GetReservationsSuccessState extends CustomerDetailsStates {}

class LastCommentsLoadingState extends CustomerDetailsStates {}
class LastCommentsErrorState extends CustomerDetailsStates {}
class LastCommentsSuccessState extends CustomerDetailsStates {}

class PopOrderState extends CustomerDetailsStates {}
