import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/di.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../common/freezed/freezed.dart';
import '../../../common/widgets/day_periods_selector.dart';
import '../../../resources/assets_manager.dart';
import '../cubit/branch_time_frame_cubit.dart';
import '../cubit/branch_time_frame_states.dart';

class BranchTimeFrameView extends StatelessWidget {
  const BranchTimeFrameView(
      {super.key, required this.branch, required this.onUpdateTimeFrames});
  final Branch branch;
  final Function(List<DayTimeFrameObject>) onUpdateTimeFrames;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchTimeFrameCubit(
        branch,
        onUpdateTimeFrames,
        instance(),
        instance(),
      )..initTimeFrames(context),
      child: const _BranchTimeFrameViewBuilder(),
    );
  }
}

class _BranchTimeFrameViewBuilder extends StatelessWidget {
  const _BranchTimeFrameViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchTimeFrameCubit, BranchTimeFrameStates>(
      builder: (context, state) {
        final cubit = BranchTimeFrameCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            leadingWidth: AppSize.s70,
            leading: Padding(
              padding: context.leadingPadding,
              child: const BackButton(),
            ),
            title: Text(cubit.branch.name),
            actions: [
              if (cubit.canUpdate)
                IconButton(
                  onPressed: () => cubit.saveTimeFrames(context),
                  icon: SvgPicture.asset(SvgAssets.calendarCheck),
                ),
              AppSize.s20.width,
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () async => cubit.initTimeFrames(context),
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: AppPadding.p50),
              children: [
                /* -------------------------------------------------------------------------- */
                /*                               Branch Periods                               */
                /* -------------------------------------------------------------------------- */
                ConditionalBuilder(
                  condition: cubit.loadingTimeFrames,
                  /* ----------------------------- Loading Shimmer ---------------------------- */
                  builder: (context) =>
                      ShimmerHelpers.getTimeFrameShimmer(context),
                  /* ------------------------------- Day Periods ------------------------------ */
                  fallback: (context) => AppPeriodsBuilder(
                    selectedDay: cubit.timeFrames.selectedDay,
                    onSelectDay: cubit.selectDay,
                    onSelectPeriod: cubit.onSelectDayPeriod,
                    selectedPeriods:
                        cubit.getDayPeriods(cubit.timeFrames.selectedDay!),
                  ),
                ),
                AppSize.s40.height,
                /* -------------------------------------------------------------------------- */
                /*                                 Save Button                                */
                /* -------------------------------------------------------------------------- */
                if (cubit.canUpdate)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p20),
                    child: ConditionalBuilder(
                      condition: cubit.loadingTimeFrames,
                      builder: (context) => ShimmerHelpers.getFieldShimmer(),
                      fallback: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppButton(
                              text: AppStrings.save.tr(),
                              onPressed: () {
                                cubit.saveTimeFrames(context);
                              }),
                          AppSize.s20.height,
                          Text(
                            'pleaseWait3MinutesAfterUpdateToSeeChanges.'.tr(),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                /* -------------------------------- Safe Area ------------------------------- */
                SafeArea(
                  top: false,
                  child: AppSize.s0.height,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
