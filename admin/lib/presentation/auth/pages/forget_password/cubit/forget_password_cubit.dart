import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/auth/forget_password_usecase.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/app_preferences.dart';
import '../../../../../domain/usecases/backend/auth/reset_password_usecase.dart';
import '../../../../../domain/usecases/backend/auth/verify_otp_usecase.dart';
import '../../../../common/freezed/freezed.dart';
import '../../../../resources/language_manager.dart';
import '../../../../resources/strings_manager.dart';
import 'forget_password_states.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordStates> {
  ForgetPasswordCubit(this._preferences, this._forgetPasswordUseCase,
      this._verifyOtpUseCase, this._resetPasswordUseCase)
      : super(ForgetPasswordInitialState());
  static ForgetPasswordCubit get(context) => BlocProvider.of(context);
  final AppPreferences _preferences;
  final ForgetPasswordUseCase _forgetPasswordUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  ForgetPasswordObject forgetPasswordObject = ForgetPasswordObject(
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    Constants.empty,
    false,
    false,
  );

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
  String resetToken = Constants.empty;
  int currentPage = 0;

  dispose() {
    // if (currentPage != 0) return;
    // viewsController.dispose();
    // scrollController.dispose();
    // titlesController.dispose();
    // forgetPasswordObject.emailController.dispose();
    // forgetPasswordObject.passwordController.dispose();
    // forgetPasswordObject.confirmPasswordController.dispose();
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

  goBack({int steps = 1}) {
    currentPage -= steps;
    titlesController.animateToPage(
      currentPage,
      duration: _movingDuration,
      curve: _curve,
    );
    viewsController.animateToPage(
      currentPage,
      duration: _movingDuration,
      curve: _curve,
    );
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
  /*                                 Email Page                                 */
  /* -------------------------------------------------------------------------- */
  final emailFormKey = GlobalKey<FormState>();
  final newPasswordFormKey = GlobalKey<FormState>();

/* -------------------------------------------------------------------------- */
  /*                                     OTP                                    */
  /* -------------------------------------------------------------------------- */
  sendOtpCode() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(emailFormKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    (await _forgetPasswordUseCase.execute(
      forgetPasswordObject.emailController.text.trim(),
    ))
        .fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (token) {
        resetToken = token;
        PopupsManager.dismiss();
        goNext();
      },
    );
  }

  verifyOtpCode(String otp) async {
    PopupsManager.showLoadingDialog();
    final input = VerifyOtpUseCaseInputs(resetToken, otp);
    (await _verifyOtpUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (_) => {PopupsManager.dismiss(), goNext()},
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              New Password Page                             */
  /* -------------------------------------------------------------------------- */
  switchShowPassword() {
    forgetPasswordObject = forgetPasswordObject.copyWith(
      showPassword: !forgetPasswordObject.showPassword,
    );
    emit(ChangePasswordVisibilityState());
  }

  switchShowConfirmPassword() {
    forgetPasswordObject = forgetPasswordObject.copyWith(
      showConfirmPassword: !forgetPasswordObject.showConfirmPassword,
    );
    emit(ChangePasswordVisibilityState());
  }

  changePassword(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(newPasswordFormKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = ResetPasswordUseCaseInputs(
        resetToken, forgetPasswordObject.passwordController.text);
    (await _resetPasswordUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (_) => {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr()),
        context.pop(),
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Validators                                 */
  /* -------------------------------------------------------------------------- */
  String? passwordValidator(String? val) =>
      val == null || val.length < 8 ? AppStrings.passwordInvalid.tr() : null;
  String? rePasswordValidator(String? val) =>
      forgetPasswordObject.passwordController.text != val
          ? AppStrings.rePasswordNotMatch.tr()
          : null;

  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;

  String? emailValidator(String? val) =>
      val == null || !val.isValidEmail ? AppStrings.emailInvalid.tr() : null;
}
