import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../resources/popups_manager.dart';
import 'otp_states.dart';

class OtpCubit extends Cubit<OtpStates> {
  OtpCubit(this.onVerifyOtp, this.onPop) : super(OtpInitialState());
  static OtpCubit get(context) => BlocProvider.of(context);
  StreamController<ErrorAnimationType> errorController = StreamController();
  TextEditingController otpController = TextEditingController();
  final Function(String) onVerifyOtp;
  final VoidCallback onPop;
  onVerify(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (otpController.text.length != 6) {
      errorController.add(ErrorAnimationType.shake);
    } else {
      try {
        onVerifyOtp.call(otpController.text);
      } catch (error) {
        /* --------------- On Verifying Error - ex : OTP Code is Wrong -------------- */
        errorController.add(ErrorAnimationType.shake);
        PopupsManager.showExceptionDialog(error.toString());
      }
    }
  }
}
