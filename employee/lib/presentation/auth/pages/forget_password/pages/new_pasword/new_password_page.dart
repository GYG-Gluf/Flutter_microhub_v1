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

class ForgetPasswordNewPassPage extends StatelessWidget {
  const ForgetPasswordNewPassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordStates>(
      builder: (context, state) {
        var cubit = ForgetPasswordCubit.get(context);
        return Form(
          key: cubit.newPasswordFormKey,
          canPop: false,
          onPopInvoked: (_) => cubit.goBack(steps: 2),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p25),
            child: Column(
              children: [
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BackButton(),
                ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                                New-Password                                */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.forgetPasswordObject.passwordController,
                  obscureText: !cubit.forgetPasswordObject.showPassword,
                  textInputAction: TextInputAction.next,
                  validator: cubit.passwordValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.newPassword.tr(),
                    labelText: AppStrings.newPassword.tr(),
                    prefixIcon: const Icon(Ionicons.lock_closed_outline),
                    suffixIcon: IconButton(
                      onPressed: cubit.switchShowPassword,
                      icon: Icon(
                        cubit.forgetPasswordObject.showPassword
                            ? Ionicons.eye_off_outline
                            : Ionicons.eye_outline,
                      ),
                    ),
                  ),
                ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                               Re-New Password                              */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller:
                      cubit.forgetPasswordObject.confirmPasswordController,
                  obscureText: !cubit.forgetPasswordObject.showConfirmPassword,
                  textInputAction: TextInputAction.go,
                  validator: cubit.rePasswordValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.reNewPassword.tr(),
                    labelText: AppStrings.reNewPassword.tr(),
                    prefixIcon: const Icon(Ionicons.lock_closed_outline),
                    suffixIcon: IconButton(
                      onPressed: cubit.switchShowConfirmPassword,
                      icon: Icon(
                        cubit.forgetPasswordObject.showPassword
                            ? Ionicons.eye_off_outline
                            : Ionicons.eye_outline,
                      ),
                    ),
                  ),
                ),
                AppSize.s40.height,

                /* -------------------------------------------------------------------------- */
                /*                               Sign In Button                               */
                /* -------------------------------------------------------------------------- */
                SafeArea(
                  top: false,
                  child: AppButton(
                    onPressed: () => cubit.changePassword(context),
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
