import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/otp_field.dart';
import '../../../../resources/strings_manager.dart';
import '../../../../resources/values_manager.dart';
import '../cubit/otp_cubit.dart';
import '../cubit/otp_states.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key, required this.onVerifyOtp, required this.onPop});
  final Function(String) onVerifyOtp;
  final VoidCallback onPop;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OtpCubit(onVerifyOtp, onPop),
      child: const _OtpViewBuilder(),
    );
  }
}

class _OtpViewBuilder extends StatelessWidget {
  const _OtpViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpStates>(
      builder: (context, state) {
        var cubit = OtpCubit.get(context);
        return Form(
          canPop: false,
          onPopInvoked: (didPop) => cubit.onPop(),
          // onPopInvokedWithResult: (_, x) => cubit.onPop(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p25),
            child: Column(
              children: [
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BackButton(),
                ),
                AppSize.s20.height,

                /* ------------------------------- Phone Field ------------------------------ */
                OtpCodeField(
                  controller: cubit.otpController,
                  errorController: cubit.errorController,
                ),
                AppSize.s25.height,
                /* ----------------------------- Button Builder ----------------------------- */
                AppButton(
                  text: AppStrings.verify.tr(),
                  onPressed: () => cubit.onVerify(context),
                ),
                AppSize.s30.height,

                /* ----------------------------- Footer Builder ----------------------------- */
                // AuthPageFooter(
                //   message: AppStrings.notReceiveCode.tr(),
                //   btnText: AppStrings.sendAgain.tr(),
                //   onTap: () {},
                // ),
                AppSize.s20.height,
              ],
            ),
          ),
        );
      },
    );
  }
}
