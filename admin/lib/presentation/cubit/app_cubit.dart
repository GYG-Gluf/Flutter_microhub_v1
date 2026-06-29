import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/main/profile/view/employee_details_view.dart';
import 'package:easybook/presentation/orders/view/orders_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../all_bookings/view/all_bookings_view.dart';
import '../analysis/view/analysis_view.dart';
import '../branches/branch_calendar/view/branch_calendar_view.dart';
import '../branches/view/branches_view.dart';
import '../financial/view/financial_view.dart';
import '../resources/assets_manager.dart';
import '../resources/color_manager.dart';
import '../resources/constants_manager.dart';
import '../resources/language_manager.dart';
import '../resources/routes_manager.dart';
import '../resources/strings_manager.dart';
import '../resources/values_manager.dart';
import 'app_states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit(this._preferences) : super(AppInitState());
  final AppPreferences _preferences;
  static AppCubit get(context) => BlocProvider.of(context);
  final pageController = PageController();

  /* -------------------------------------------------------------------------- */
  /*                            Bottom Navigation Bar                           */
  /* -------------------------------------------------------------------------- */
  int _bnbIndex = 0;
  int get bnbIndex => _bnbIndex;

  void changeBnbIndex(int index) {
    _bnbIndex = index;
    // pageController.animateToPage(index,
    //     duration: const Duration(milliseconds: 300), curve: Curves.ease,);
    emit(ChangeBnbState());
  }

  bool get isAdmin =>
      Constants.role == UserRole.ADMIN || Constants.role == UserRole.SUPERADMIN;

  bool get isAccountant => Constants.role == UserRole.ACCOUNTANT;

  bool get isCoordinator => Constants.role == UserRole.COORDINATOR;

  List<BottomNavigationBarItem> get bnbItems => [
        /* ---------------------------------- Home ---------------------------------- */
        if (!isCoordinator)
          _getBnbItem(
            label: AppStrings.home.tr(),
            icon: IconsAssets.home,
            isSelected: _bnbIndex == 0,
          ),
        /* -------------------------------- Reservations -------------------------------- */
        if (isAdmin || isCoordinator)
          _getBnbItem(
            label: AppStrings.reservations.tr(),
            icon: IconsAssets.calendar,
            isSelected: _bnbIndex == (isAdmin ? 1 : 0),
          ),

        /* -------------------------------- Financial ------------------------------- */
        if (!isCoordinator)
          _getBnbItem(
            label: "",
            size: AppSize.s23,
            icon: IconsAssets.analysis,
            isSelected: _bnbIndex == (!isAdmin ? 1 : 2),
          ),
        /* -------------------------------- All Bookings -------------------------------- */
        if (isAdmin)
          _getBnbMaterialItem(
            label: 'كل الحجوزات',
            icon: Icons.list_alt_rounded,
            isSelected: _bnbIndex == 3,
          ),
        /* -------------------------------- Refunded Orders -------------------------------- */
        if (isAccountant)
          _getBnbItem(
            label: AppStrings.refundedOrders.tr(),
            icon: IconsAssets.offer,
            isSelected: _bnbIndex == 2,
          ),

        /* --------------------------------  Orders -------------------------------- */
        if (isCoordinator)
          _getBnbItem(
            label: AppStrings.absentOrders.tr(),
            icon: IconsAssets.absent,
            isSelected: _bnbIndex == 1,
          ),

        /* -------------------------------- Profile -------------------------------- */

        if (isCoordinator)
          _getBnbItem(
            label: AppStrings.personalInfo.tr(),
            icon: IconsAssets.user,
            isSelected: _bnbIndex == 2,
          ),

        // /* --------------------------------- Settings -------------------------------- */
        // _getBnbItem(
        //   label: AppStrings.settings.tr(),
        //   icon: IconsAssets.settings,
        //   isSelected: _bnbIndex == (!isAdmin ? 2 : 3),
        // ),
      ];
  _getBnbItem({
    required String label,
    required String icon,
    double size = AppSize.s27,
    required isSelected,
  }) =>
      BottomNavigationBarItem(
        label: label,
        icon: Padding(
          padding: const EdgeInsets.only(top: AppPadding.p10),
          child: Image.asset(
            icon,
            height: size,
            fit: BoxFit.contain,
            color: isSelected ? ColorManager.primary : null,
          ),
        ),
      );

  _getBnbMaterialItem({
    required String label,
    required IconData icon,
    required bool isSelected,
  }) =>
      BottomNavigationBarItem(
        label: label,
        icon: Padding(
          padding: const EdgeInsets.only(top: AppPadding.p10),
          child: Icon(
            icon,
            size: AppSize.s27,
            color: isSelected ? ColorManager.primary : ColorManager.grey2,
          ),
        ),
      );
  late final List<Widget> adminMainViews = [
        /* ---------------------------------- home ---------------------------------- */
        if (!isAdmin && !isAccountant && !isCoordinator)
          const BranchesView(), // index 0 for non-admin, non-accountant, non-coordinator
        if (isAdmin || isAccountant)
          const AnalysisHomeView(), // index 0 for admin or accountant
        if (isAdmin && !isAccountant || isCoordinator)
          const BranchCalendarView(
              branch:
                  null), // index 1 for admin (if not accountant) or coordinator
        if (isAdmin || isAccountant)
          const FinancialView(), // index 2 for admin or accountant
        if (isAdmin)
          const AllBookingsView(), // index 3 for admin
        if (isAccountant || isCoordinator)
          const OrdersView(), // index 3 for accountant or coordinator
        if (isCoordinator) const MyProfileView(), // index 4 for coordinator
      ];

  /* -------------------------------------------------------------------------- */
  /*                                   Logout                                   */
  /* -------------------------------------------------------------------------- */
  onLogout(BuildContext context) {
    _preferences.destroy().then(
          (_) => initRemoteSourceModule().then(
            (_) {
              if (context.mounted) context.replace(Routes.auth);
            },
          ),
        );
  }

  bool get isArabic => _preferences.isArabic;

  onSwitchLanguage(BuildContext context, LanguageType language) {
    _preferences.setLanguage(language);
    AppConstants.isArabic = _preferences.isArabic;
    emit(ChangeLanguageState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Cached Data                                */
  /* -------------------------------------------------------------------------- */
  DateTime? cachedStartDate;
  DateTime? cachedEndDate;
  final List<Branch> cachedBranchs = [];
  final List<ReservationOrder> cachedOrders = [];
  final List<TopReservation> cachedTopReserations = [];
  final List<ReportChart> cachedAnalysisReport = [];
  HomeAnalysis? cachedHomeAnalysis;
  updateCacheFromTo(DateTime from, DateTime to) {
    cachedStartDate = from;
    cachedEndDate = to;
  }

  updateCachedBranchs(List<Branch> value) {
    cachedBranchs.clear();
    cachedBranchs.addAll(value);
  }

  updateCachedOrders(List<ReservationOrder> value) {
    cachedOrders.clear();
    cachedOrders.addAll(value);
  }

  updateCachedReservations(List<TopReservation> value) {
    cachedTopReserations.clear();
    cachedTopReserations.addAll(value);
  }

  updateCachedAnalysisReport(List<ReportChart> value) {
    cachedAnalysisReport.clear();
    cachedAnalysisReport.addAll(value);
  }

  updateCachedHomeAnalysis(HomeAnalysis value) {
    cachedHomeAnalysis = value;
  }
}
