import 'package:easy_stepper/easy_stepper.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ReservationStepper extends StatelessWidget {
  const ReservationStepper(
      {super.key,
      required this.titles,
      required this.currentStep,
      this.onChange});
  final List<String> titles;
  final int currentStep;
  final Function(int)? onChange;
  @override
  Widget build(BuildContext context) {
    return EasyStepper(
      activeStep: currentStep,
      activeStepTextColor: Colors.black87,
      finishedStepTextColor: Colors.black87,
      internalPadding: AppSize.s70,
      showLoadingAnimation: false,
      stepRadius: AppSize.s25,
      stepAnimationDuration: const Duration(milliseconds: 500),
      showStepBorder: false,
      lineStyle: const LineStyle(
        lineType: LineType.normal,
      ),
      activeStepBackgroundColor: ColorManager.white,
      unreachedStepBackgroundColor: ColorManager.offWhite,
      finishedStepBackgroundColor: ColorManager.primary,
      steps: [
        ...titles.map(
          (item) => EasyStep(
            title: item,
            enabled: false,
            activeIcon: const Icon(Icons.add_circle_rounded),
            icon: const Icon(Icons.access_alarms_rounded),
            finishIcon: const Icon(Icons.check_rounded),
          ),
        ),
      ],
      onStepReached: onChange,
    );
  }
}
