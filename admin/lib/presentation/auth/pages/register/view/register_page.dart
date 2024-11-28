import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../common/widgets/app_button.dart';
import '../../../../resources/constants_manager.dart';
import '../../../../resources/strings_manager.dart';
import '../../../../resources/values_manager.dart';
import '../../../cubit/auth_cubit.dart';
import '../../../cubit/auth_states.dart';

class AuthRegisterPage extends StatelessWidget {
  const AuthRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      builder: (context, state) {
        var cubit = AuthCubit.get(context);
        return Form(
          key: cubit.registerFormKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p25),
            child: Column(
              children: [
                /* -------------------------------------------------------------------------- */
                /*                               User Name Field                              */
                /* -------------------------------------------------------------------------- */

                TextFormField(
                  controller: cubit.registerObject.nameController,
                  textInputAction: TextInputAction.next,
                  validator: cubit.fieldsValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.name.tr(),
                    labelText: AppStrings.name.tr(),
                    prefixIcon: const Icon(Ionicons.person_add_outline),
                  ),
                ),
                AppSize.s20.height,

                /* -------------------------------------------------------------------------- */
                /*                                 Email Field                                */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.registerObject.emailController,
                  textInputAction: TextInputAction.next,
                  validator: cubit.emailValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.email.tr(),
                    labelText: AppStrings.email.tr(),
                    prefixIcon: const Icon(Ionicons.mail_outline),
                  ),
                ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                             Phone Number Field                             */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.registerObject.phoneController,
                  textInputAction: TextInputAction.next,
                  validator: cubit.fieldsValidator,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: AppStrings.phoneNumber.tr(),
                    labelText: AppStrings.phoneNumber.tr(),
                    prefixIcon: const Icon(Ionicons.phone_portrait_outline),
                  ),
                ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                               Password Field                               */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.registerObject.passwordController,
                  obscureText: !cubit.registerObject.showPassword,
                  textInputAction: TextInputAction.go,
                  validator: cubit.passwordValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.password.tr(),
                    labelText: AppStrings.password.tr(),
                    prefixIcon: const Icon(Ionicons.lock_closed_outline),
                    suffixIcon: IconButton(
                      onPressed: cubit.switchShowRegisterPassword,
                      icon: Icon(
                        cubit.registerObject.showPassword
                            ? Ionicons.eye_off_outline
                            : Ionicons.eye_outline,
                      ),
                    ),
                  ),
                ),
                AppSize.s20.height,

                /* -------------------------------------------------------------------------- */
                /*                              Confirm Password                              */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.registerObject.confirmPasswordController,
                  obscureText: !cubit.registerObject.showRePassword,
                  textInputAction: TextInputAction.go,
                  validator: cubit.rePasswordValidator,
                  decoration: InputDecoration(
                    hintText: AppStrings.reInsertPassword.tr(),
                    labelText: AppStrings.reInsertPassword.tr(),
                    prefixIcon: const Icon(Ionicons.lock_closed_outline),
                    suffixIcon: IconButton(
                      onPressed: cubit.switchShowRegisterRePassword,
                      icon: Icon(
                        cubit.registerObject.showRePassword
                            ? Ionicons.eye_off_outline
                            : Ionicons.eye_outline,
                      ),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                               Terms&Condition                              */
                /* -------------------------------------------------------------------------- */
                ConstrainedBox(
                  constraints: const BoxConstraints(
                      maxWidth: AppConstants.maxScreenWidth),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppPadding.p23),
                    child: Row(
                      children: [
                        Checkbox(
                          value: cubit.registerObject.acceptTerms,
                          onChanged: (_) => cubit.switchRegisterTerms(),
                        ),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              /* --------------------------------- Message -------------------------------- */
                              text: "${AppStrings.iAgreeFor.tr()} - ",
                              children: [
                                /* --------------------------------- Button --------------------------------- */
                                TextSpan(
                                  text: AppStrings.termsAndConditions.tr(),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () =>
                                        context.push(Routes.termsAndConditions),
                                  style: Theme.of(context)
                                      .textButtonTheme
                                      .style
                                      ?.textStyle
                                      ?.resolve({})?.copyWith(
                                          color: ColorManager.primary),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                               Sign In Button                               */
                /* -------------------------------------------------------------------------- */
                SafeArea(
                  top: false,
                  child: AppButton(
                    onPressed: cubit.registerObject.acceptTerms
                        ? cubit.register
                        : null,
                    text: AppStrings.register.tr(),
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
