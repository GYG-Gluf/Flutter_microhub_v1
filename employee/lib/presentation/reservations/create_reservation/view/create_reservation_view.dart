import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/expandable_scaffold_page_builder.dart';
import '../cubit/create_reservation_cubit.dart';
import '../cubit/create_reservation_states.dart';
import '../pages/deposit_page.dart';
import '../pages/reservation_calendar.dart';
import '../pages/select_client_page.dart';
import '../pages/select_services_page.dart';
import '../widgets/reservation_stepper.dart';

class CreateReservationView extends StatelessWidget {
  const CreateReservationView(
      {super.key,
      required this.onCreateReservation,
      this.initialBranch,
      this.initialDate});
  final Function(ReservationOrder) onCreateReservation;
  final Branch? initialBranch;
  final DateTime? initialDate;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateReservationCubit(
        initialBranch: initialBranch,
        initialDate: initialDate,
        onCreateReservation: onCreateReservation,
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..init()
        ..getBranches()
        ..getServices()
        ..getPaymentTypes(),
      child: const _CreateReservationViewBuilder(),
    );
  }
}

class _CreateReservationViewBuilder extends StatelessWidget {
  const _CreateReservationViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReservationCubit, CreateReservationStates>(
      builder: (context, state) {
        final cubit = CreateReservationCubit.get(context);
        return ExpandableScaffoldPageBuilder(
          controller: cubit.pageController,
          header: [
            SafeArea(
              bottom: false,
              child: ReservationStepper(
                currentStep: cubit.currentPage,
                titles: [
                  AppStrings.selectClient.tr(),
                  if (cubit.selectedRootosh.isEmpty)
                    AppStrings.selectServices.tr(),
                  AppStrings.selectDateTime.tr(),
                  AppStrings.addDeposit.tr(),
                ],
              ),
            ),
          ],
          children: [
            const SelectClientPage(),
            if (cubit.selectedRootosh.isEmpty) const SelectServicesPage(),
            const ReservationCaledarPage(),
            const ReservationDepositPage(),
          ],
        );
      },
    );
  }
}
