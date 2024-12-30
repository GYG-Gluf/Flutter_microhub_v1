import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/coupons/create_gift_coupon_usecase.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../domain/models/backend_models.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/usecases/backend/coupons/coupon_by_id_usecase.dart';
import '../../../../domain/usecases/backend/coupons/update_coupon_usecase.dart';
import '../../../../domain/usecases/backend/customers/customer_comments_usecase.dart';
import '../../../../domain/usecases/backend/customers/get_cutomer_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../../domain/usecases/backend/orders/add_comment_usecase.dart';
import '../../../../domain/usecases/backend/orders/assign_order_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_order_status_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_payment_status_usecase.dart';
import '../../../../domain/usecases/backend/orders/first_time_order_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_comments_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_review_usecase.dart';
import '../../../../domain/usecases/backend/orders/refund_order_usecase.dart';
import '../../../../domain/usecases/backend/orders/review_comment_usecase.dart';
import '../../../../domain/usecases/backend/payment_methods/get_payment_method_usecase.dart';
import '../../../../domain/usecases/backend/receipts/get_reservation_receipt_usecase.dart';
import '../../../../domain/usecases/backend/receipts/get_reservation_refnud_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/routes_manager.dart';
import '../../../shareble_offers/widgets/coupon_details.dart';
import '../../add_order_comment/view/add_comment_view.dart';
import 'order_details_states.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsStates> {
  OrderDetailsCubit(
    this.order,
    this._reviewCommentUseCase,
    this._employeesUseCase,
    this._commentsUseCase,
    this._receiptUseCase,
    this._orderStatusUseCase,
    this._orderPaymentStatusUseCase,
    this._getCustomerUseCase,
    this._assignOrderUseCase,
    this._firstTimeOrderUseCase,
    this._orderReviewUseCase,
    this._customerCommentsUseCase,
  ) : super(OrderDetailsInitState());
  static OrderDetailsCubit get(context) => BlocProvider.of(context);
  final ReservationOrder order;
  final OrderCommentUseCase _commentsUseCase;
  final CustomerCommentsUseCase _customerCommentsUseCase;
  final ReviewCommentUseCase _reviewCommentUseCase;
  final ReservationReceiptUseCase _receiptUseCase;
  final GetCustomerUseCase _getCustomerUseCase;
  final ChangeOrderStatusUseCase _orderStatusUseCase;
  final ChangeOrderPaymentStatusUseCase _orderPaymentStatusUseCase;
  final AssignOrderUseCase _assignOrderUseCase;
  final FirstTimeOrderUseCase _firstTimeOrderUseCase;
  final OrderReviewUseCase _orderReviewUseCase;
  List<String> get servicies =>
      (AppConstants.isArabic ? order.serviceArabic : order.serviceEnglish)
          .split(", ");

  bool get isArtist => Constants.role == UserRole.ARTIST;

  String getWaitingTime() {
    String result = '';
    if (order.assignedAt != null && order.startedWorkingAt != null) {
      int minutes =
          order.startedWorkingAt!.difference(order.assignedAt!).inMinutes;
      result += "$minutes ${AppStrings.minute.tr()}\n";
    }
    if (order.assignedAt != null) {
      result += "${order.assignedAt!.toLocal().localTimeFormat} - ";
    }
    if (order.startedWorkingAt != null) {
      result += order.startedWorkingAt!.toLocal().localTimeFormat;
    }
    return result;
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Employees                                 */
  /* -------------------------------------------------------------------------- */
  final EmployeesUseCase _employeesUseCase;
  final List<Employee> employees = [];
  PaginationObject _paginationObject = PaginationObject(
    100,
    1,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  /* -------------------------------------------------------------------------- */
  /*                                Get Employees                               */
  /* -------------------------------------------------------------------------- */
  bool loadingEmployees = false;
  getEmployees({bool force = false}) async {
    if (_paginationObject.reachedMaxPages && !force) return;
    loadingEmployees = true;
    emit(GetEmployeesLoadingState());

    final input = EmployeesUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      order: _paginationObject.order,
      filterText: _paginationObject.employeeName,
      branch: null,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        employees.clear();
        if (result.totalPages <= _paginationObject.currentPage) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }
        _paginationObject = _paginationObject.copyWith(
          currentPage: result.currentPage,
        );
        employees.addAll(result.items);
        loadingEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Comments                                  */
  /* -------------------------------------------------------------------------- */
  OrderComment? comment;
  bool isLoadingComment = false;
  bool isCommentError = false;
  getOrderComment() async {
    isLoadingComment = true;
    isCommentError = false;
    emit(GetCommentLoadingState());
    _commentsUseCase.execute(order.id).then(
          (usecase) => usecase.fold(
            (failure) {
              isLoadingComment = false;
              isCommentError = true;
              emit(GetCommentErrorState());
            },
            (value) {
              isLoadingComment = false;

              if (value.id.isNotEmpty) {
                setOrderComment(value);
                availableComments.removeWhere((item) => item.id == value.id);
              }

              emit(GetCommentSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Add Comment                               */
  /* -------------------------------------------------------------------------- */
  setOrderComment(OrderComment value) {
    comment = value;
    emit(GetCommentSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                Submit Rating                               */
  /* -------------------------------------------------------------------------- */
  submitRating(
    BuildContext context,
    double before,
    double after,
    String commentBefore,
    String commentAfter,
  ) {
    PopupsManager.showLoadingDialog();
    final input = ReviewCommentUseCaseInputs(
      newestRating: after.ceil(),
      oldestRating: before.ceil() == 0 ? 1 : before.ceil(),
      order: order.id,
      commentBefore: commentBefore,
      commentAfter: commentAfter,
    );
    _reviewCommentUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.isReviewed = true;
              getOrderComment();
              // getOrderReview();
              PopupsManager.showSuccessDialog(
                  AppStrings.addedSuccessfully.tr());
              Navigator.of(context).pop();
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Change Order Status                            */
  /* -------------------------------------------------------------------------- */
  changeOrderStatus(OrderStatus value, File? image) {
    PopupsManager.showLoadingDialog();

    final input = ChangeOrderStatusUseCaseInputs(
      orderId: order.id,
      status: value,
      image: image,
    );
    _orderStatusUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.status = value;
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              emit(ChangeOrderStatusSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Refuns Order                                */
  /* -------------------------------------------------------------------------- */
  refundOrder(
      String amount, String reason, String? paymentMethod, File? image) {
    PopupsManager.showLoadingDialog();

    final input = RefundOrderUseCaseInputs(
      orderId: order.id,
      amount: amount,
      reason: reason,
      paymentMethodId: paymentMethod,
      image: image,
    );
    instance<RefundOrderUseCase>().execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.status = OrderStatus.Refuneded;
              order.refundReason = result.refundReason;
              order.refundReceipt = result.refundReceipt;
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              emit(ChangeOrderStatusSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                            Change Payment Status                           */
  /* -------------------------------------------------------------------------- */
  List<PaymentMethod> paymentTypes = [];
  getPaymentTypes(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    return (await instance<PaymentMethodsUseCase>().execute(null)).fold(
      (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        context.pop();
      },
      (result) {
        PopupsManager.dismiss();
        paymentTypes.clear();
        paymentTypes.addAll(result);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                            Change Payment Status                           */
  /* -------------------------------------------------------------------------- */
  changPaymentStatus(OrderPaymentStatus value, String paymentId, File? image) {
    PopupsManager.showLoadingDialog();

    final input = ChangeOrderPaymentStatusUseCaseInputs(
      orderId: order.id,
      paymentId: paymentId,
      status: value,
      image: image,
    );
    _orderPaymentStatusUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.paymentStatus = value;
              if (isSharableOffer && value == OrderPaymentStatus.Paid) {
                createGiftCoupon();
              } else {
                PopupsManager.showSuccessDialog(
                    AppStrings.updatedSuccessfully.tr());
              }

              emit(ChangePaymentStatusSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Assign Artist                               */
  /* -------------------------------------------------------------------------- */
  chnageArtist(Employee e) {
    PopupsManager.showLoadingDialog();
    final input = AssignOrderUseCaseInputs(
      orderId: order.id,
      artistId: e.id,
    );
    _assignOrderUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failre) => PopupsManager.showExceptionDialog(failre.message),
            (_) {
              order.artist = e;
              changeOrderStatus(OrderStatus.InQueue, null);

              onUpdateOrder(order);
              // PopupsManager.showSuccessDialog(
              //     AppStrings.updatedSuccessfully.tr());
              emit(UpdateOrderState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Update Order                                */
  /* -------------------------------------------------------------------------- */
  onUpdateOrder(ReservationOrder updated) {
    order.date = updated.date;
    order.reservation?.startTime = updated.reservation!.startTime;
    order.reservation?.endTime = updated.reservation!.endTime;
    order.artist = updated.artist;
    order.branch = updated.branch;
    // print(order.reservation?.startTime);
    // onUpdateOrder(updated);
    emit(UpdateOrderState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Slider Selector                              */
  /* -------------------------------------------------------------------------- */
  String selectedSlider = AppStrings.services;

  var sliderController = PageController();
  changeSliderSelection(String value) {
    selectedSlider = value;

    sliderController.animateToPage(
      _getSliderPage(),
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
    emit(ChangeSliderState());
  }

  int _getSliderPage() => switch (selectedSlider) {
        AppStrings.services => 0,
        AppStrings.confirmedEmployee => 1,
        AppStrings.artist => 2,
        AppStrings.comment => 3,
        AppStrings.receipt => 4,
        AppStrings.attachments => 5,
        AppStrings.coupon => 6,
        _ => 0,
      };

  /* -------------------------------------------------------------------------- */
  /*                               Create Receipt                               */
  /* -------------------------------------------------------------------------- */
  createReceipt(BuildContext context, bool showPrices) {
    if (order.reservation == null) return;
    PopupsManager.showLoadingDialog();
    _receiptUseCase.execute(order.reservation!.id).then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(failure.message);
            },
            (result) {
              result.orderDate = order.reservation!.startTime;
              // result.order = order;
              result.showPrices = showPrices;
              result.order = order;
              PopupsManager.dismiss();
              context.push(Routes.ticket, extra: result);
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Refund Receipt                               */
  /* -------------------------------------------------------------------------- */
  createRefundReceipt(BuildContext context, bool showPrices) {
    if (order.reservation == null) return;
    PopupsManager.showLoadingDialog();
    instance<ReservationRefundReceiptUseCase>()
        .execute(order.reservation!.id)
        .then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(failure.message);
            },
            (result) {
              PopupsManager.dismiss();
              if (result.isNotEmpty) {
                result.first.orderDate = order.reservation!.startTime;
                // result.first.order = order;
                result.first.showPrices = showPrices;
                context.push(Routes.ticket, extra: result.first);
              }
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Order Review                                */
  /* -------------------------------------------------------------------------- */
  // final List<Review> orderReview = [];
  // bool loadingOrderReview = false;
  // getOrderReview() {
  //   loadingOrderReview = true;
  //   emit(GetReviewLoadingState());
  //   _orderReviewUseCase.execute(order.id).then(
  //         (usecase) => usecase.fold(
  //           (failure) {
  //             loadingOrderReview = false;
  //             emit(GetReviewErrorState());
  //           },
  //           (result) {
  //             orderReview.clear();
  //             orderReview.addAll(result);
  //             loadingOrderReview = false;
  //             emit(GetReviewSuccessState());
  //           },
  //         ),
  //       );
  // }

  /* -------------------------------------------------------------------------- */
  /*                            Sharable Offer Module                           */
  /* -------------------------------------------------------------------------- */
  final List<SystemService> completedServieces = [];
  bool get isSharableOffer =>
      order.sharableOfferId != null && order.sharableOfferId!.isNotEmpty;
  /* ------------------------------------ - ----------------------------------- */
  bool isOfferServiceSelected(SystemService service) =>
      completedServieces.where((item) => item.id == service.id).isNotEmpty;
  /* ------------------------------------ - ----------------------------------- */
  selectSharableOfferService(SystemService service) {
    bool isSelected = isOfferServiceSelected(service);
    if (isSelected) {
      completedServieces.removeWhere((item) => item.id == service.id);
    } else {
      completedServieces.add(service);
    }
    emit(UpdatedCompletedServices());
  }

  /* -------------------------------------------------------------------------- */
  /*                             Create Gift Coupon                             */
  /* -------------------------------------------------------------------------- */
  List<SystemService> get couponServices =>
      (order.couponId == null
          ? order.reservation?.services
          : giftCoupon?.leftServices) ??
      <SystemService>[];

  createGiftCoupon({Function(GiftCoupon)? onSeccuess}) {
    PopupsManager.showLoadingDialog();
    final input = CreateGiftCouponUseCaseInputs(
      orderId: order.id,
      customerId: order.customer!.id,
    );
    instance<CreateGiftCouponUseCase>().execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (coupon) {
              PopupsManager.dismiss();
              order.couponId = coupon.id;
              getGiftCoupon();
              onSeccuess?.call(coupon);
            },
          ),
        );
  }

  /* ------------------------------------ - ----------------------------------- */
  bool couponUpdated = false;
  updateGiftCoupon(String couponId, List<SystemService> takenServices,
      {VoidCallback? onSeccuess}) {
    PopupsManager.showLoadingDialog();
    final input = UpdateCouponUseCaseInputs(
      id: couponId,
      serviceTaken: takenServices.map((item) => item.id).toList(),
    );
    return instance<UpdateCouponUseCase>().execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (coupon) {
              couponUpdated = true;
              emit(GetGiftCouponSuccessState());
              PopupsManager.dismiss();
              onSeccuess?.call();
            },
          ),
        );
  }

  openCoupon(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      barrierColor: ColorManager.primary,
      isScrollControlled: true,
      builder: (context) => CouponDetailsBuilder(
        coupon: giftCoupon!,
        onCanceled: () {
          context.pop();
          giftCoupon = null;
          emit(GetGiftCouponSuccessState());
          // getGiftCoupon();
        },
      ),
    );
  }

  /* ------------------------------------ - ----------------------------------- */
  GiftCoupon? giftCoupon;
  bool loadingGiftCoupon = false;
  getGiftCoupon() {
    if (order.couponId == null || order.sharableOfferId == null) return;
    loadingGiftCoupon = true;
    emit(GetGiftCouponLoadingState());
    instance<CouponByIdUseCase>().execute(order.couponId!).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingGiftCoupon = false;
              emit(GetGiftCouponErrorState());
            },
            (result) {
              loadingGiftCoupon = false;
              giftCoupon = result;
              emit(GetGiftCouponSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Customer                                  */
  /* -------------------------------------------------------------------------- */
  getCustomer(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    _getCustomerUseCase.execute(order.customer!.phoneNumber).then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(
                  AppStrings.customerNotFound.tr());
            },
            (result) {
              PopupsManager.dismiss();
              context.push(Routes.customerDetails, extra: result);
            },
          ),
        );
  }

/* -------------------------------------------------------------------------- */
  /*                              Get Last Comments                             */
  /* -------------------------------------------------------------------------- */
  final List<OrderComment> availableComments = [];
  bool loadingPastComments = false;
  getCustomerComments() async {
    if (order.customer == null) return;
    loadingPastComments = true;
    availableComments.clear();
    emit(LastCommentsLoadingState());

    final input = CustomerCommentsUseCaseInputs(
      id: order.customer!.id,
      page: 1,
      limit: 6,
      sort: SortType.DESC,
    );

    (await _customerCommentsUseCase.execute(input)).fold(
      (failure) {
        loadingPastComments = false;
        emit(LastCommentsErrorState());
      },
      (result) {
        availableComments.addAll(result.items);
        availableComments.removeWhere((item) => item.id == comment?.id);
        loadingPastComments = false;
        emit(LastCommentsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Comment                                  */
  /* -------------------------------------------------------------------------- */
  showCommentTaker(BuildContext context, {VoidCallback? onSuccess}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      barrierColor: ColorManager.primary,
      builder: (context) => OrderCommentView(
        order: order.id,
        onOrderComment: setOrderComment,
      ),
    ).whenComplete(
      () {
        if (comment != null && order.status == OrderStatus.Working) {
          changeOrderStatus(OrderStatus.Completed, null);
          onSuccess?.call();
        }
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open Order Details                             */
  /* -------------------------------------------------------------------------- */
  refreshOrderDetails(BuildContext context) {
    PopupsManager.showLoadingDialog();
    instance<OrderDetailsUseCase>().execute(order.id).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (updated) {
              PopupsManager.dismiss();
              order.status = updated.status;
              order.paymentMethod = updated.paymentMethod;
              order.paymentStatus = updated.paymentStatus;
              order.refundReason = updated.refundReason;
              order.refundReceipt = updated.refundReceipt;
              order.artist = updated.artist;
              order.confirmedBy = updated.confirmedBy;
              order.confirmPayemntReceipt = updated.confirmPayemntReceipt;
              order.assignedAt = updated.assignedAt;
              order.isReviewed = updated.isReviewed;
              order.startedWorkingAt = updated.startedWorkingAt;
              emit(state);
              // context.push(Routes.orderDetails, extra: order);
            },
          ),
        );
  }
}
