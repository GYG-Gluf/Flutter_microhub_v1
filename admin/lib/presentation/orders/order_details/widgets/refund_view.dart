import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../common/widgets/app_button.dart';
import '../../../reservations/create_reservation/widgets/reservation_image_picker.dart';

class RefundViewBuilder extends StatefulWidget {
  const RefundViewBuilder({super.key, required this.onConfirm});
  final Function(String, String, File) onConfirm;

  @override
  State<RefundViewBuilder> createState() => _RefundViewBuilderState();
}

class _RefundViewBuilderState extends State<RefundViewBuilder> {
  File? image;
  final reason = TextEditingController();
  final amount = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Scaffold(
        body: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            vertical: AppPadding.p40,
            horizontal: AppPadding.p30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /* -------------------------------------------------------------------------- */
              /*                                   App bar                                  */
              /* -------------------------------------------------------------------------- */
              AppBar(
                title: Text(AppStrings.refund.tr()),
              ),
              AppSize.s20.height,
              /* -------------------------------------------------------------------------- */
              /*                                   Amount                                   */
              /* -------------------------------------------------------------------------- */
              TextFormField(
                validator: (value) => value.orEmpty().isEmpty
                    ? AppStrings.requiredMsg.tr()
                    : null,
                controller: amount,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: "00",
                  labelText: AppStrings.amount.tr(),
                  suffix: Text(AppStrings.sar.tr()),
                ),
              ),
              AppSize.s20.height,
              /* -------------------------------------------------------------------------- */
              /*                                   Reason                                   */
              /* -------------------------------------------------------------------------- */
              TextFormField(
                validator: (value) => value.orEmpty().isEmpty
                    ? AppStrings.requiredMsg.tr()
                    : null,
                textInputAction: TextInputAction.done,
                controller: reason,
                decoration: InputDecoration(
                  hintText: AppStrings.reason.tr(),
                  labelText: AppStrings.reason.tr(),
                ),
              ),
              AppSize.s40.height,
              /* -------------------------------------------------------------------------- */
              /*                                    Image                                   */
              /* -------------------------------------------------------------------------- */

              ReservationImagePicker(
                selected: image,
                onPick: (picked) => setState(() {
                  image = picked;
                }),
              ),
              AppSize.s40.height,

              /* -------------------------------------------------------------------------- */
              /*                                   Button                                   */
              /* -------------------------------------------------------------------------- */
              AppButton(
                text: AppStrings.confirm.tr(),
                onPressed: image == null
                    ? null
                    : () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        if (!(formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        Navigator.pop(context);
                        widget.onConfirm(
                            amount.text, reason.text.trim(), image!);
                      },
              )
            ],
          ),
        ),
      ),
    );
  }
}
