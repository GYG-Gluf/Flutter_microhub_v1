import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/expandable_scaffold_page_builder.dart';
import '../../../../resources/strings_manager.dart';
import '../../../pages/otp/view/otp_view.dart';
import '../../../widgets/auth_layout_header.dart';
import '../../../widgets/header_title.dart';
import '../cubit/forget_password_cubit.dart';
import '../cubit/forget_password_states.dart';
import '../pages/email/email_page.dart';
import '../pages/new_pasword/new_password_page.dart';

class ForgetPasswrodView extends StatelessWidget {
  const ForgetPasswrodView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(
        instance(),
        instance(),
        instance(),
        instance(),
      ),
      child: const _ForgetPasswrodViewBuilder(),
    );
  }
}

class _ForgetPasswrodViewBuilder extends StatelessWidget {
  const _ForgetPasswrodViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordStates>(
      builder: (context, state) {
        var cubit = ForgetPasswordCubit.get(context);

        return Form(
          onPopInvokedWithResult: (didPop, _) => cubit.dispose(),
          child: ExpandableScaffoldPageBuilder(
            controller: cubit.viewsController,
            header: [
              /* -------------------------------------------------------------------------- */
              /*                               Header Builder                               */
              /* -------------------------------------------------------------------------- */
              AuthLayoutHeader(
                controller: cubit.titlesController,
                isArabic: cubit.isArabic,
                titles: forgetPasswordTitles,
                onSwitchLanguage: cubit.onSwitchLanguage,
              ),
            ],
            children: [
              /* ---------------------------------- Login -------------------------------- */
              const ForgetPasswordEmailPage(),
              /* -------------------------------- OTP Page -------------------------------- */
              OtpView(onVerifyOtp: cubit.verifyOtpCode, onPop: cubit.goBack),
              /* ---------------------------- New Password Page --------------------------- */
              const ForgetPasswordNewPassPage(),
            ],
          ),
        );
      },
    );
  }

  get forgetPasswordTitles => [
        /* ------------------------------ Login Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.forgetPassword.tr(),
          subTitle: AppStrings.loginHint.tr(),
        ),
        /* ------------------------------ Register Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.otpCode.tr(),
          subTitle: AppStrings.otpHint.tr(),
        ),
        /* ------------------------------ OTP Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.newPassword.tr(),
          subTitle: AppStrings.newPasswordHint.tr(),
        ),
      ];
}
