import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../main/home/view/home_view.dart';
import '../main/profile/view/employee_details_view.dart';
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
  bool get isReceptionist => Constants.role == UserRole.RECEPTIONIST;

  List<BottomNavigationBarItem> get bnbItems => [
        /* ---------------------------------- Home ---------------------------------- */
        _getBnbItem(
          label: AppStrings.home.tr(),
          icon: IconsAssets.home,
          isSelected: _bnbIndex == 0,
        ),
        /* -------------------------------- Reservations -------------------------------- */
        _getBnbItem(
          label: "-",
          icon: IconsAssets.user,
          isSelected: _bnbIndex == 1,
        ),
      ];
  _getBnbItem({
    required String label,
    required String icon,
    required isSelected,
  }) =>
      BottomNavigationBarItem(
        label: label,
        icon: Padding(
          padding: const EdgeInsets.only(top: AppPadding.p10),
          child: Image.asset(
            icon,
            height: AppSize.s27,
            fit: BoxFit.contain,
            color: isSelected ? ColorManager.primary : null,
          ),
        ),
      );

  get adminMainViews => [
        const ArtistHomeView(),
        const MyProfileView(),
      ];

  /* -------------------------------------------------------------------------- */
  /*                                   Logout                                   */
  /* -------------------------------------------------------------------------- */
  onLogout(BuildContext context) {
    _preferences.destroy().then(
          (_) => initRemoteSourceModule().then(
            (_) {
              if (!context.mounted) return;
              context.replace(Routes.auth);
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
  updateCachedBranchs(List<Branch> value) {
    cachedBranchs.clear();
    cachedBranchs.addAll(value);
  }

  final List<ReservationOrder> cachedOrders = [];
  final List<TopReservation> cachedTopReserations = [];
  final List<ReportChart> cachedAnalysisReport = [];
  HomeAnalysis? cachedHomeAnalysis;
  updateCacheFromTo(DateTime from, DateTime to) {
    cachedStartDate = from;
    cachedEndDate = to;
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
