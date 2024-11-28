import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../common/widgets/app_button.dart';
import '../../../../resources/strings_manager.dart';
import '../../../../resources/values_manager.dart';
import '../../../cubit/auth_cubit.dart';
import '../../../cubit/auth_states.dart';

class AuthLoginPage extends StatelessWidget {
  const AuthLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      builder: (context, state) {
        var cubit = AuthCubit.get(context);
        return Form(
          key: cubit.loginFormKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p25),
            child: Column(
              children: [
                /* -------------------------------------------------------------------------- */
                /*                               User Name Field                              */
                /* -------------------------------------------------------------------------- */

                TextFormField(
                  controller: cubit.loginObject.emailController,
                  textInputAction: TextInputAction.next,
                  validator: cubit.emailValidator,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: AppStrings.email.tr(),
                    labelText: AppStrings.email.tr(),
                    prefixIcon: const Icon(Ionicons.mail_outline),
                  ),
                ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                               Password Field                               */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.loginObject.passwordController,
                  obscureText: !cubit.loginObject.showPassword,
                  textInputAction: TextInputAction.go,
                  validator: cubit.fieldsValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.password.tr(),
                    labelText: AppStrings.password.tr(),
                    prefixIcon: const Icon(Ionicons.lock_closed_outline),
                    suffixIcon: IconButton(
                      onPressed: cubit.switchShowLoginPassword,
                      icon: Icon(
                        cubit.loginObject.showPassword
                            ? Ionicons.eye_off_outline
                            : Ionicons.eye_outline,
                      ),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                               Forget Password                              */
                /* -------------------------------------------------------------------------- */
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppConstants.maxScreenWidth,
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppPadding.p23),
                    child: Row(
                      children: [
                        Checkbox(
                          value: cubit.loginObject.rememberMe,
                          onChanged: (_) => cubit.switchLoginRemember(),
                        ),
                        Expanded(
                          child: Text(
                            AppStrings.rememerMe.tr(),
                            textAlign: TextAlign.start,
                          ),
                        ),
                        TextButton(
                          onPressed: () => cubit.onForgetPassword(context),
                          child: Text(AppStrings.forgetPassword.tr()),
                        ),
                      ],
                    ),
                  ),
                ),
                AppSize.s30.height,

                /* -------------------------------------------------------------------------- */
                /*                               Sign In Button                               */
                /* -------------------------------------------------------------------------- */
                SafeArea(
                  top: false,
                  child: AppButton(
                    onPressed: () => cubit.login(context),
                    text: AppStrings.login.tr(),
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
