import 'package:easybook/presentation/main/view/main_view.dart';
import 'package:easybook/presentation/orders/order_action_history/view/order_action_history_view.dart';
import 'package:easybook/presentation/orders/view/orders_view.dart';
import 'package:easybook/presentation/reports/view/employee_orders_view.dart';
import 'package:easybook/presentation/reports/view/payment_methods_report_view.dart';
import 'package:easybook/presentation/reports/view/report_view.dart';
import 'package:easybook/presentation/reports/view/reports_history_view.dart';
import 'package:easybook/presentation/reports/view/servises_report.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../app/di.dart';
import '../../domain/models/backend_models.dart';
import '../admin_panel/pages/employees_positions/view/employees_positions_view.dart';
import '../admin_panel/pages/employees_types/view/employees_types_view.dart';
import '../admin_panel/pages/payment_types/view/pay_types_view.dart';
import '../auth/pages/forget_password/view/forget_password_view.dart';
import '../auth/view/auth_view.dart';
import '../branches/branch_calendar/view/branch_calendar_view.dart';
import '../branches/branch_details/view/branch_details_view.dart';
import '../branches/branch_time_frame/view/branch_time_frame_view.dart';
import '../branches/view/branches_view.dart';
import '../common/freezed/freezed.dart';
import '../customers/cutomer_comments/view/cutomer_comments_view.dart';
import '../customers/cutomer_details/view/customer_details_view.dart';
import '../customers/view/customers_view.dart';
import '../employees/employee_details/view/employee_details_view.dart';
import '../employees/view/employees_view.dart';
import '../offers/offer_details/view/offer_details_view.dart';
import '../offers/select_offer/view/select_offer_view.dart';
import '../offers/view/offers_view.dart';
// import '../orders/edit_order/view/edit_order_view.dart';
// import '../orders/order_details/view/order_details_view.dart';
import '../orders/edit_order/view/edit_order_view.dart';
import '../orders/order_details/view/order_details_view.dart';
import '../receipts/view/receipts_view.dart';
import '../reservations/create_reservation/view/create_reservation_view.dart';
import '../reservations/reservation_details/view/reservation_details_view.dart';
import '../search/view/search_view.dart';
import '../services/create_service/view/create_service_view.dart';
import '../services/edit_service/view/edit_service_view.dart';
import '../services/rootosh/create_rootosh/view/create_rootosh_view.dart';
import '../services/rootosh/edit_rootosh/view/edit_rootosh_view.dart';
import '../services/rootosh/view/rootosh_view.dart';
import '../services/view/services_view.dart';
import '../shareble_offers/offer_details/view/offer_details_view.dart';
import '../shareble_offers/select_offer/view/select_offer_view.dart';
import '../shareble_offers/view/offers_view.dart';
import '../terms_and_conditions/terms_and_conditions_view.dart';
import '../ticket/view/ticket_view.dart';
import '../trash/view/trash_view.dart';

class Routes {
  static const String auth = "/auth";
  static const String forgetPassword = "/forgetPassword";
  static const String services = "/services";
  static const String branches = "/branches";
  static const String addService = "/addService";
  static const String editService = "/editService";
  static const String rootosh = "/rootosh";
  static const String serviceRootosh = "/serviceRootosh";
  static const String createServiceRootosh = "/createServiceRootosh";
  static const String editServiceRootosh = "/editServiceRootosh";
  static const String addRootosh = "/addRootosh";
  static const String editRootosh = "/editRootosh";
  static const String employeeTypes = "/employeeTypes";
  static const String paymentTypes = "/paymentTypes";
  static const String employeePositions = "/employeePositions";
  static const String offers = "/offers";
  static const String sharableOffers = "/sharableOffers";
  static const String employees = "/employees";
  static const String customers = "/customers";
  static const String receipts = "/receipts";
  static const String selectOffer = "/selectOffer";
  static const String selectSharableOffer = "/selectSharableOffer";
  static const String adminMain = "/adminMain";
  static const String employee = "/employee";
  static const String offerDetails = "/offerDetails";
  static const String sharableOfferDetails = "/sharableOfferDetails";
  static const String addReservation = "/addReservation";
  static const String reservationDetails = "/reservationDetails";
  static const String orders = "/orders";
  static const String orderDetails = "/orderDetails";
  static const String editOrder = "/editOrder";
  static const String branchDetails = "/branchDetails";
  static const String branchCalendar = "/branchCalendar";
  static const String addTimeFrame = "/addTimeFrame";
  static const String termsAndConditions = "/termsAndConditions";
  static const String ticket = "/ticket";
  static const String customerDetails = "/customerDetails";
  static const String customerComments = "/customerComments";
  static const String analysisView = "/analysisView";
  static const String search = "/search";
  static const String reportView = "/reportView";
  static const String reportsHistoryView = "/reportsHistoryView";
  static const String employeeOrdersView = "/employeeOrdersView";
  static const String paymentMethodsReport = "/paymentMethodsReport";
  static const String servicesReport = "/servicesReport";
  static const String orderActionHistoryView = "/orderActionHistoryView";
  static const String trash = "/trash";
}

class RouteGenerator {
  static String? initRoute;
  static final router = GoRouter(
    initialLocation: initRoute ?? Routes.auth,
    routes: [
      /* -------------------------------------------------------------------------- */
      /*                                 Auth Route                                 */
      /* -------------------------------------------------------------------------- */
      GoRoute(
          path: Routes.auth,
          builder: (context, state) {
            initAuthenticationModule();
            return const AuthView();
          }),

      /* -------------------------------------------------------------------------- */
      /*                               Forget Password                              */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.forgetPassword,
        builder: (context, state) {
          initForgetPasswordModule();
          return const ForgetPasswrodView();
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                           Super Admin Home Route                           */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.adminMain,
        builder: (context, state) {
          initMainModule();
          return   AdminMainView(
            initialIndex:      state.extra 
            as int?,
          );
        },
      ),
      GoRoute(
        path: Routes.branches,
        builder: (context, state) {
          return const BranchesView();
        },
      ),
      GoRoute(
        path: Routes.search,
        builder: (context, state) {
          return const SearchView();
        },
      ),
      GoRoute(
        path: Routes.reportView,
        builder: (context, state) {
          return const ReportView();
        },
      ),
      GoRoute(
        path: Routes.reportsHistoryView,
        builder: (context, state) {
          return const ReportsHistoryView();
        },
      ),
      GoRoute(
        path: Routes.employeeOrdersView,
        builder: (context, state) {
          return EmployeeOrdersView(
            empId: state.extra as String,
          );
        },
      ),
      GoRoute(
        path: Routes.paymentMethodsReport,
        builder: (context, state) {
          return PaymentMethodsReportView();
        },
      ),
      GoRoute(
        path: Routes.servicesReport,
        builder: (context, state) {
          return ServicesReportView();
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                                  Branches                                  */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.branchDetails,
        builder: (context, state) {
          return BranchDetailsView(
            branch: state.extra as Branch,
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                  Customers                                 */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.customers,
        builder: (context, state) {
          return const CustomersView();
        },
      ),
      GoRoute(
        path: Routes.customerDetails,
        builder: (context, state) {
          return CustomerDetailsView(
            customer: state.extra as Customer,
          );
        },
      ),
      GoRoute(
        path: Routes.customerComments,
        builder: (context, state) {
          return CustomerCommentsView(
            customer: state.extra as Customer,
          );
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                                  Receipts                                  */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.receipts,
        builder: (context, state) {
          return const ReceiptsView();
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                   Orders                                   */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.orders,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          String? branchId;
          DateTime? startDate;
          DateTime? endDate;
          for (int i = 0; i < args.length; i++) {
            final item = args[i];
            switch (i) {
              case 0:
                branchId = item;
                break;
              case 1:
                startDate = item;
                break;
              case 2:
                endDate = item;
                break;
            }
          }
          return OrdersView(
            branch: branchId,
            startDate: startDate,
            endDate: endDate,
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                   Tickeˇ                                   */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.ticket,
        builder: (context, state) {
          return TicketView(
            receipt: state.extra as OrderReceipt,
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                  Employees                                 */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.employees,
        builder: (context, state) {
          return EmployeesView(branch: state.extra as Branch?);
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Service Rootosh                              */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.serviceRootosh,
        builder: (context, state) {
          return ServiceRootoshView(
            service: state.extra as SystemService,
          );
        },
      ),
      GoRoute(
        path: Routes.createServiceRootosh,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return CreateServiceRootoshView(
            service: args[0],
            onCreateRootosh: args[1],
          );
        },
      ),
      GoRoute(
        path: Routes.editServiceRootosh,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return EditServiceRootoshView(
            service: args[0],
            rootosh: args[1],
            onEdit: args[2],
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                             Terms & Conditions                             */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.termsAndConditions,
        builder: (context, state) {
          return const TermsAndConditionsView();
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                 Time Frames                                */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.addTimeFrame,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return BranchTimeFrameView(
            branch: args[0] as Branch,
            onUpdateTimeFrames: args[1] as Function(List<DayTimeFrameObject>),
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                               Branch Calendar                              */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.branchCalendar,
        builder: (context, state) {
          initMainModule();
          return BranchCalendarView(branch: state.extra as Branch?);
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                  Services                                  */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.services,
        builder: (context, state) {
          initSystemServicesModule();
          return const ServicesView();
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                                 Add Service                                */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.addService,
        builder: (context, state) {
          return CreateServiceView(
            onCreateService: state.extra as Function(SystemService),
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                Edit Service                                */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.editService,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          final service = args[0] as SystemService;
          final onEdit = args[1] as Function(SystemService);
          return EditServiceView(
            service: service,
            onEditService: onEdit,
          );
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                                Reservations                                */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.addReservation,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          DateTime? initialDate;
          if (args.length > 2 && args[2] is DateTime) {
            initialDate = args[2];
          }
          return CreateReservationView(
            initialBranch: args[0],
            onCreateReservation: args[1],
            initialDate: initialDate,
          );
        },
      ),
      /* ------------------------------------ - ----------------------------------- */
      GoRoute(
        path: Routes.orderDetails,
        builder: (context, state) {
          return OrderDetailsView(order: state.extra as ReservationOrder);
        },
      ),
      /* ------------------------------------ - ----------------------------------- */
      GoRoute(
        path: Routes.editOrder,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return EditOrderView(
            order: args[0],
            onEdit: args[1],
          );
        },
      ),
      /* ----------------------------------- -, ----------------------------------- */
      GoRoute(
        path: Routes.reservationDetails,
        builder: (context, state) {
          return ReservationDetailsView(
            reservation: state.extra as Reservation,
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                               Employee TYpes                               */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.employeeTypes,
        builder: (context, state) {
          return const EmployeesTypesView();
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                             Employee Positions                             */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.employeePositions,
        builder: (context, state) {
          return const EmployeesPositionsView();
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                              Employee Details                              */
      /* -------------------------------------------------------------------------- */

      GoRoute(
        path: Routes.employee,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return EmployeeDetailsView(
            employee: args[0] as Employee,
            onUpdateEmployee: args[1] as Function(Employee),
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                Payment Types                               */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.paymentTypes,
        builder: (context, state) {
          initPaymentMethodsModule();
          return const PaymentsTypesView();
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                Offers Route                                */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.offers,
        builder: (context, state) {
          initOffersModule();
          return const OffersView();
        },
      ),
      GoRoute(
        path: Routes.selectOffer,
        builder: (context, state) {
          initOffersModule();
          final args = state.extra as List<dynamic>;
          return SelectOfferView(
            branch: args[0],
            onSelectOffer: args[1],
          );
        },
      ),
      GoRoute(
        path: Routes.offerDetails,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return OfferDetailsView(
            offer: args[0] as Offer,
            onEditOffer: args[1] as Function(Offer),
            switchOfferActive: args[2] as Function(Offer),
            onDeleteOffer: args[3] as Function(BuildContext, Offer),
          );
        },
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Sharable Offers                              */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.sharableOffers,
        builder: (context, state) {
          initOffersModule();
          return const SharableOffersView();
        },
      ),
      GoRoute(
        path: Routes.selectSharableOffer,
        builder: (context, state) {
          initOffersModule();
          final args = state.extra as List<dynamic>;
          return SelectSharableOfferView(
            branch: args[0],
            onSelectSharableOffer: args[1],
          );
        },
      ),
      GoRoute(
        path: Routes.sharableOfferDetails,
        builder: (context, state) {
          final args = state.extra as List<dynamic>;
          return SharableOfferDetailsView(
            offer: args[0] as Offer,
            onEditOffer: args[1] as Function(Offer),
            switchOfferActive: args[2] as Function(Offer),
            onDeleteOffer: args[3] as Function(BuildContext, Offer),
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                               Order Action History                         */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.orderActionHistoryView,
        builder: (context, state) {
          initReservationsModule();
          return const OrderActionHistoryView(
            orderId: 'ee11448d-2715-43b6-8d92-c52a149ec461',
          );
        },
      ),
      /* -------------------------------------------------------------------------- */
      /*                                    Trash                                   */
      /* -------------------------------------------------------------------------- */
      GoRoute(
        path: Routes.trash,
        builder: (context, state) {
          initTrashModule();
          return const TrashView();
        },
      ),
    ],
  );
}
