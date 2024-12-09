import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../app/constants.dart';
import '../../../app/di.dart';
import '../../../domain/usecases/backend/auth/login_usecase.dart';
import '../../../domain/usecases/backend/auth/register_usecase.dart';
import '../../common/freezed/freezed.dart';
import '../../notifications/cubit/notifications_cubit.dart';
import '../../resources/language_manager.dart';
import '../../resources/popups_manager.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import 'auth_states.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit(
    this._appCubit,
    this._preferences,
    this._loginUseCase,
    this._registerUseCase,
  ) : super(AuthInitialState());
  static AuthCubit get(context) => BlocProvider.of(context);
  final AppCubit _appCubit;
  final AppPreferences _preferences;
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  /* -------------------------------------------------------------------------- */
  /*                                App Language                                */
  /* -------------------------------------------------------------------------- */
  bool get isArabic => _preferences.isArabic;

  onSwitchLanguage(BuildContext context, LanguageType language) {
    _preferences.setLanguage(language);
    emit(ChangeLanguageState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Controllers                                */
  /* -------------------------------------------------------------------------- */
  final PageController viewsController = PageController();
  final PageController titlesController = PageController();
  final ScrollController scrollController = ScrollController();
  int currentPage = 0;

  dispose() {
    viewsController.dispose();
    scrollController.dispose();
    titlesController.dispose();
  }

  /* -------------------------------------------------------------------------- */
  /*                              Pages Management                              */
  /* -------------------------------------------------------------------------- */
  final _movingDuration = const Duration(milliseconds: 300);
  final _curve = Curves.easeIn;

  goNext() {
    currentPage++;
    titlesController.nextPage(duration: _movingDuration, curve: _curve);
    viewsController.nextPage(duration: _movingDuration, curve: _curve);
  }

  goBack() {
    currentPage--;
    titlesController.previousPage(duration: _movingDuration, curve: _curve);
    viewsController.previousPage(duration: _movingDuration, curve: _curve);
  }

  onChangePage(int index) {
    currentPage = index;
    emit(OnChangePageState());
    viewsController.animateToPage(index,
        duration: _movingDuration, curve: _curve);
    titlesController.animateToPage(index,
        duration: _movingDuration, curve: _curve);
  }

  /* -------------------------------------------------------------------------- */
  /*                                Login Module                                */
  /* -------------------------------------------------------------------------- */
  final loginFormKey = GlobalKey<FormState>();
  LoginObject loginObject = LoginObject(
    TextEditingController(),
    TextEditingController(),
    false,
    false,
  );

  /* ------------------------------- Remember Me ------------------------------- */
  switchLoginRemember() {
    loginObject = loginObject.copyWith(rememberMe: !loginObject.rememberMe);
    emit(SwitchPasswordVisibility());
  }

  /* -------------------------------- Password -------------------------------- */
  switchShowLoginPassword() {
    loginObject = loginObject.copyWith(showPassword: !loginObject.showPassword);
    emit(SwitchPasswordVisibility());
  }

  login(BuildContext context) async {
    if (!(loginFormKey.currentState?.validate() ?? false)) return;
    FocusManager.instance.primaryFocus?.unfocus();
    PopupsManager.showLoadingDialog();
    /* ---------------------------------- Input --------------------------------- */
    final input = LoginUseCaseInputs(
      loginObject.emailController.text.trim(),
      loginObject.passwordController.text.trim(),
    );
    /* ----------------------------- Excute Use Case ---------------------------- */
    (await _loginUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        final userRole = initUserRole(result.accessToken);
        if (userRole != null &&
            (userRole == UserRole.ARTIST ||
                userRole == UserRole.ARTISTMANAGER ||
                userRole == UserRole.RECEPTIONIST)) {
          PopupsManager.dismiss();
          _preferences.setName(result.name);
          _preferences.setToken(result.accessToken);
          _preferences.setRefreshToken(result.refreshToken);
          Constants.role = userRole;

          _preferences.init();
          instance.reset().then(
            (_) {
              initAppModule().then(
                (_) {
                  if (Constants.role == UserRole.RECEPTIONIST) {
                    RouteGenerator.initRoute = Routes.branchCalendar;
                  } else {
                    RouteGenerator.initRoute = Routes.employeeMain;
                  }
                  
                  context.replace(RouteGenerator.initRoute!);
                  NotificationsCubit.get(context).initNotifications();
                },
              );
            },
          );
        } else {
          PopupsManager.showExceptionDialog(AppStrings.notFoundError.tr());
        }
      },
    );
  }

  UserRole? initUserRole(String token) {
    final userRole = JwtDecoder.tryDecode(token)?["role"];
    UserRole? role;
    if (userRole != null) {
      for (var item in UserRole.values) {
        if (item.name == userRole) {
          role = item;
          break;
        }
      }
    }
    return role;
  }

  onForgetPassword(BuildContext context) async {
    await context.push(Routes.forgetPassword);
    emit(AuthInitialState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Register Module                              */
  /* -------------------------------------------------------------------------- */
  final registerFormKey = GlobalKey<FormState>();
  RegisterObject registerObject = RegisterObject(
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    false,
    false,
    false,
  );

  /* ---------------------------------- Terms --------------------------------- */
  switchRegisterTerms() {
    registerObject =
        registerObject.copyWith(acceptTerms: !registerObject.acceptTerms);
    emit(SwitchPasswordVisibility());
  }

  /* -------------------------------- Password -------------------------------- */
  switchShowRegisterPassword() {
    registerObject =
        registerObject.copyWith(showPassword: !registerObject.showPassword);
    emit(SwitchPasswordVisibility());
  }

  switchShowRegisterRePassword() {
    registerObject =
        registerObject.copyWith(showRePassword: !registerObject.showRePassword);
    emit(SwitchPasswordVisibility());
  }

  /* -------------------------------- Register -------------------------------- */
  register() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(registerFormKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = RegisterUseCaseInputs(
      username: registerObject.nameController.text.trim(),
      email: registerObject.emailController.text.trim(),
      phone: registerObject.phoneController.text.trim(),
      password: registerObject.passwordController.text.trim(),
      role: UserRole.ARTIST,
    );
    (await _registerUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (_) {
        PopupsManager.showSuccessDialog(AppStrings.accountCreated.tr());
        onChangePage(0);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                     OTP                                    */
  /* -------------------------------------------------------------------------- */
  sendOtpCode() {
    goNext();
  }

  verifyOtpCode(String otp) {}

  /* -------------------------------------------------------------------------- */
  /*                                 Validators                                 */
  /* -------------------------------------------------------------------------- */
  String? passwordValidator(String? val) =>
      val == null || val.length < 8 ? AppStrings.passwordInvalid.tr() : null;
  String? rePasswordValidator(String? val) =>
      registerObject.passwordController.text != val
          ? AppStrings.rePasswordNotMatch.tr()
          : null;

  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;

  String? emailValidator(String? val) =>
      val == null || !val.isValidEmail ? AppStrings.emailInvalid.tr() : null;
}
