abstract class TicketStates{}

class TicketInitState extends TicketStates{}
class HideLottieState extends TicketStates{}

class PayTicketLoadingState extends TicketStates{}
class PayTicketErrorState extends TicketStates{}
class PayTicketSuccessState extends TicketStates{}

class CancelTicketLoadingState extends TicketStates{}
class CancelTicketErrorState extends TicketStates{}
class CancelTicketSuccessState extends TicketStates{}
        