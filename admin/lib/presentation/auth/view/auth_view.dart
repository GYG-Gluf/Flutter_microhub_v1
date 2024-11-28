import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common/widgets/expandable_scaffold_page_builder.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_states.dart';
import '../pages/login/view/login_page.dart';
import '../pages/otp/view/otp_view.dart';
import '../pages/register/view/register_page.dart';
import '../widgets/auth_layout_header.dart';
import '../widgets/header_title.dart';
import '../widgets/register_login_switch.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(
        AppCubit.get(context),
        instance(),
        instance(),
        instance(),
      ),
      child: const _AuthViewBuilder(),
    );
  }
}

class _AuthViewBuilder extends StatelessWidget {
  const _AuthViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      builder: (context, state) {
        var cubit = AuthCubit.get(context);

        return ExpandableScaffoldPageBuilder(
          controller: cubit.viewsController,
          header: [
            /* -------------------------------------------------------------------------- */
            /*                               Header Builder                               */
            /* -------------------------------------------------------------------------- */
            AuthLayoutHeader(
              controller: cubit.titlesController,
              isArabic: cubit.isArabic,
              onSwitchLanguage: cubit.onSwitchLanguage,
              titles: authTitles,
            ),
          ],
          // fixedPageHeader: [
          //   /* -------------------------------------------------------------------------- */
          //   /*                            Login Register Slider                           */
          //   /* -------------------------------------------------------------------------- */
          //   Padding(
          //     padding: const EdgeInsets.all(AppPadding.p20),
          //     child: RegisterLoginSwitch(
          //       index: cubit.currentPage,
          //       sliderWidth: context.screen.width / 2 - 20.w,
          //       onChange: cubit.onChangePage,
          //     ),
          //   ),
          // ],
          children: [
            /* ---------------------------------- Login -------------------------------- */
            const AuthLoginPage(),
            /* -------------------------------- Register -------------------------------- */
            const AuthRegisterPage(),
            /* -------------------------------- OTP Page -------------------------------- */
            OtpView(onVerifyOtp: cubit.verifyOtpCode, onPop: cubit.goBack),
          ],
        );
      },
    );
  }

  get authTitles => [
        /* ------------------------------ Login Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.login.tr(),
          subTitle: AppStrings.loginHint.tr(),
        ),
        /* ------------------------------ Register Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.register.tr(),
          subTitle: AppStrings.registerHint.tr(),
        ),
        /* ------------------------------ OTP Header ------------------------------ */
        AuthTitleHeader(
          title: AppStrings.otpCode.tr(),
          subTitle: AppStrings.otpHint.tr(),
        ),
      ];
}



