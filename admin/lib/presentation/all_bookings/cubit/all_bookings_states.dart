abstract class AllBookingsStates {}

class AllBookingsInitState extends AllBookingsStates {}

class AllBookingsLoadingState extends AllBookingsStates {}

class AllBookingsSuccessState extends AllBookingsStates {}

class AllBookingsErrorState extends AllBookingsStates {
  final String message;
  AllBookingsErrorState(this.message);
}
