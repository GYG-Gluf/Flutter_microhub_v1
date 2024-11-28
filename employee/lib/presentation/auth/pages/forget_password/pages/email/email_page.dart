import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../../common/widgets/app_button.dart';
import '../../../../../resources/strings_manager.dart';
import '../../../../../resources/values_manager.dart';
import '../../cubit/forget_password_cubit.dart';
import '../../cubit/forget_password_states.dart';

class ForgetPasswordEmailPage extends StatelessWidget {
  const ForgetPasswordEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordStates>(
      builder: (context, state) {
        var cubit = ForgetPasswordCubit.get(context);
        return Form(
          key: cubit.emailFormKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p25),
            child: Column(
              children: [
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BackButton(),
                ),
                /* -------------------------------------------------------------------------- */
                /*                               User Name Field                              */
                /* -------------------------------------------------------------------------- */

                TextFormField(
                  controller: cubit.forgetPasswordObject.emailController,
                  textInputAction: TextInputAction.next,
                  validator: cubit.emailValidator,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: AppStrings.email.tr(),
                    labelText: AppStrings.email.tr(),
                    prefixIcon: const Icon(Ionicons.mail_outline),
                  ),
                ),
                AppSize.s40.height,

                /* -------------------------------------------------------------------------- */
                /*                               Sign In Button                               */
                /* -------------------------------------------------------------------------- */
                SafeArea(
                  top: false,
                  child: AppButton(
                    onPressed: () => cubit.sendOtpCode(),
                    text: AppStrings.forgetPassword.tr(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
