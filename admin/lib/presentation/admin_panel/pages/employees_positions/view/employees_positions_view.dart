import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/app_list_tile.dart';
import '../create_position/view/create_position_view.dart';
import '../cubit/employees_positions_cubit.dart';
import '../cubit/employees_positions_states.dart';
import '../edit_position/view/edit_emplyee_position_view.dart';

class EmployeesPositionsView extends StatelessWidget {
  const EmployeesPositionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EmployeesPositionsCubit(instance())..getEmployeePositions(context),
      child: const _EmployeesPositionsViewBuilder(),
    );
  }
}

class _EmployeesPositionsViewBuilder extends StatelessWidget {
  const _EmployeesPositionsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeesPositionsCubit, EmployeePositionsStates>(
      builder: (ctx, state) {
        final cubit = EmployeesPositionsCubit.get(ctx);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   AppBAr                                   */
          /* -------------------------------------------------------------------------- */
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
            children: [
              /* -------------------------------------------------------------------------- */
              /*                                   App Bar                                  */
              /* -------------------------------------------------------------------------- */
              AppBar(
                title: Text(AppStrings.employeesPositions.tr()),
                actions: [
                  IconButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      barrierColor: ColorManager.primary,
                      builder: (context) => CreateEmployeePositionView(
                        onCreateType: cubit.onAddType,
                      ),
                    ),
                    icon: SvgPicture.asset(SvgAssets.bookmarkPlus),
                  )
                ],
              ),
              AppSize.s30.height,
              /* -------------------------------------------------------------------------- */
              /*                                 Types Title                                */
              /* -------------------------------------------------------------------------- */
              Text(
                AppStrings.types.tr(),
                style: context.textTheme.headlineSmall,
              ),
              AppSize.s20.height,
              if (cubit.isLoading) ...[
                ShimmerHelpers.listTileLoading(),
                ShimmerHelpers.listTileLoading(),
                ShimmerHelpers.listTileLoading(),
              ],

              /* -------------------------------------------------------------------------- */
              /*                                Items Builder                               */
              /* -------------------------------------------------------------------------- */
              if (!cubit.isLoading && cubit.employeePositions.isEmpty)
                Column(
                  children: [
                    AppSize.s50.height,
                    Icon(
                      Icons.tag,
                      size: AppSize.s50,
                      color: ColorManager.grey2,
                    ),
                    AppSize.s20.height,
                    Text(
                      AppStrings.noPositions.tr(),
                      style: context.textTheme.labelMedium,
                    ),
                  ],
                ),
              ...cubit.employeePositions.map(
                (position) => AppListTile(
                  arTitle: position.positionInArabic,
                  enTitle: position.positionInEnglish,
                  // subTitle: NumbersLocalization.convertToCurrentLocal(
                  //   type.usersCount.toString(),
                  // ),
                  leadingSvg: SvgAssets.bookmarksCheck,
                  onEdit: (context) => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    barrierColor: ColorManager.primary,
                    builder: (context) => EditEmployeePositionView(
                      position: position,
                      onEditPosition: cubit.onEditPosition,
                      onDeletePosition: cubit.onDeletePosition,
                    ),
                  ),
                ),
              ),
              const SafeArea(
                top: false,
                child: SizedBox(),
              ),
            ],
          ),
        );
      },
    );
  }
}
