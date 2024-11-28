abstract class OrderDetailsStates {}

class OrderDetailsInitState extends OrderDetailsStates {}

class UpdateOrderState extends OrderDetailsStates {}

class GetGiftCoupon extends OrderDetailsStates {}
class GetEmployeesLoadingState extends OrderDetailsStates {}
class GetEmployeesErrorState extends OrderDetailsStates {}
class GetEmployeesSuccessState extends OrderDetailsStates {}

class GetReviewLoadingState extends OrderDetailsStates {}
class GetReviewErrorState extends OrderDetailsStates {}
class GetReviewSuccessState extends OrderDetailsStates {}

class GetGiftCouponLoadingState extends OrderDetailsStates {}
class GetGiftCouponErrorState extends OrderDetailsStates {}
class GetGiftCouponSuccessState extends OrderDetailsStates {}

class LastCommentsLoadingState extends OrderDetailsStates {}
class LastCommentsErrorState extends OrderDetailsStates {}
class LastCommentsSuccessState extends OrderDetailsStates {}

class GetCommentLoadingState extends OrderDetailsStates {}
class UpdatedCompletedServices extends OrderDetailsStates {}

class GetCommentErrorState extends OrderDetailsStates {}

class GetCommentSuccessState extends OrderDetailsStates {}
class ChangeSliderState extends OrderDetailsStates {}
class ChangeOrderStatusSuccessState extends OrderDetailsStates {}
class ChangePaymentStatusSuccessState extends OrderDetailsStates {}
