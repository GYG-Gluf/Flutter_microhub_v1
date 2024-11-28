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
import '../create_type/view/create_emplyee_type_view.dart';
import '../cubit/employees_types_cubit.dart';
import '../cubit/employees_types_states.dart';
import '../edit_type/view/edit_emplyee_type_view.dart';

class EmployeesTypesView extends StatelessWidget {
  const EmployeesTypesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EmployeesTypesCubit(instance())..getEmployeeTypes(context),
      child: const _EmployeesTypesViewBuilder(),
    );
  }
}

class _EmployeesTypesViewBuilder extends StatelessWidget {
  const _EmployeesTypesViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeesTypesCubit, EmployeeTypesStates>(
      builder: (ctx, state) {
        final cubit = EmployeesTypesCubit.get(ctx);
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
                title: Text(AppStrings.employeeTypes.tr()),
                actions: [
                  IconButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      barrierColor: ColorManager.primary,
                      builder: (context) => CreateEmployeeTypeView(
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
              if (!cubit.isLoading && cubit.employeeTypes.isEmpty)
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
                      AppStrings.noEmployeeTypes.tr(),
                      style: context.textTheme.labelMedium,
                    ),
                  ],
                ),
              ...cubit.employeeTypes.map(
                (type) => AppListTile(
                  arTitle: type.arName,
                  enTitle: type.enName,
                  // subTitle: NumbersLocalization.convertToCurrentLocal(
                  //   type.usersCount.toString(),
                  // ),
                  leadingSvg: SvgAssets.bookmarksCheck,
                  onEdit: (context) => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    barrierColor: ColorManager.primary,
                    useSafeArea: true,
                    builder: (context) => EditEmployeeTypeView(
                      type: type,
                      onEditType: cubit.onEditType,
                      onDeleteType: cubit.onDeleteType,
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
