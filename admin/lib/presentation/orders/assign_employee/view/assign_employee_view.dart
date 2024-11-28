import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/app_list_tile.dart';
import '../../../common/widgets/items_sliding_selector.dart';
import '../../../employees/create_employee/view/create_employee_view.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../cubit/assign_employee_cubit.dart';
import '../cubit/assign_employee_states.dart';

class AssignEmployeesView extends StatelessWidget {
  const AssignEmployeesView({
    super.key,
    required this.title,
    this.branchId,
    this.role,
    required this.onSelection,
    this.initialSelectionId,
    this.blockedEmployees,
  });
  final String? branchId;
  final String title;
  final UserRole? role;
  final String? initialSelectionId;
  final List<String>? blockedEmployees;
  final Function(Employee) onSelection;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AssignEmployeeCubit(
        title,
        role,
        branchId,
        onSelection,
        blockedEmployees,
        initialSelectionId,
        instance(),
      )..getEmployees(),
      child: const _AssignEmployeesViewBuilder(),
    );
  }
}

class _AssignEmployeesViewBuilder extends StatelessWidget {
  const _AssignEmployeesViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AssignEmployeeCubit, AssignEmployeeStates>(
      builder: (context, state) {
        final cubit = AssignEmployeeCubit.get(context);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Scaffold(
            floatingActionButton: cubit.selectedEmployee == null ||
                    cubit.selectedEmployee?.id == cubit.initialSelectionId
                ? null
                : FloatingActionButton.extended(
                    label: Text(cubit.title),
                    onPressed: () {
                      cubit.onSelection.call(cubit.selectedEmployee!);
                      context.pop();
                    },
                  ),
            /* -------------------------------------------------------------------------- */
            /*                                    Body                                    */
            /* -------------------------------------------------------------------------- */
            body: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.employees.tr()),
                    actions: [
                      // IconButton(
                      //   onPressed: () => showModalBottomSheet(
                      //     context: context,
                      //     isScrollControlled: true,
                      //     useSafeArea: true,
                      //     isDismissible: false,
                      //     barrierColor: ColorManager.primary,
                      //     builder: (context) => CreateEmployeeView(
                      //       onCreateEmployee: cubit.onCreateEmployee,
                      //     ),
                      //   ),
                      //   icon: SvgPicture.asset(SvgAssets.userPlus),
                      // ),
                      // AppSize.s20.width,
                    ],
                  ),
                ),
                /* -------------------------------------------------------------------------- */
                /*                                 Search Bar                                 */
                /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                //   sliver: SliverToBoxAdapter(
                //     child: TextField(
                //       decoration: InputDecoration(
                //         prefixIcon: const Icon(Ionicons.search_outline),
                //         labelText: AppStrings.search.tr(),
                //         hintText: AppStrings.searchHere.tr(),
                //         suffixIcon: IconButton(
                //           onPressed: () {},
                //           icon: SvgPicture.asset(
                //             SvgAssets.filter,
                //             height: AppSize.s25,
                //             fit: BoxFit.contain,
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // SliverToBoxAdapter(child: AppSize.s10.height),

                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */
                if (!cubit.loadingEmployees && cubit.employees.isEmpty)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        AppSize.s50.height,
                        Icon(
                          Icons.tag,
                          size: AppSize.s50,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s20.height,
                        Text(
                          AppStrings.noEmployees.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                SliverList.separated(
                  itemCount: cubit.loadingEmployees
                      ? cubit.employees.length + 3
                      : cubit.employees.length,
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (index >= cubit.employees.length) {
                      return ShimmerHelpers.listTileLoading();
                    }
                    /* ------------------------------ View Builder ------------------------------ */
                    return _EmployeeListTile(
                      employee: cubit.employees[index],
                      selecetd: cubit.selectedEmployee,
                      onTap: () => cubit.selectEmployee(cubit.employees[index]),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const HorizontalSeperator(),
                ),
                SliverSafeArea(
                    sliver: SliverToBoxAdapter(child: AppSize.s10.height)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EmployeeListTile extends StatelessWidget {
  const _EmployeeListTile(
      {super.key, required this.employee, required this.onTap, this.selecetd});
  final Employee? selecetd;
  final Employee employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<Employee?>(
      value: employee,
      groupValue: selecetd,
      onChanged: (_) => onTap(),
      shape: const RoundedRectangleBorder(),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
      // leading: CircleAvatar(
      //   radius: AppSize.s25,
      //   backgroundImage: CachedNetworkImageProvider(employee.image),
      // ),
      /* ---------------------------------- Title --------------------------------- */
      title: Row(
        children: [
          CircleAvatar(
            radius: AppSize.s25,
            backgroundImage: CachedNetworkImageProvider(employee.image),
          ),
          AppSize.s20.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.theme.listTileTheme.titleTextStyle,
                ),
                Text(
                  position.orEmpty(),
                  style: context.theme.listTileTheme.subtitleTextStyle,
                ),
              ],
            ),
          ),
          AppSize.s20.width,
          const Icon(
            Icons.location_on_rounded,
            color: ColorManager.primary,
          ),
          Text(
            (employee.branch?.name).orEmpty(),
            style: context.textTheme.labelLarge,
          ),
        ],
      ),
      /* ------------------------------- Sub- Title ------------------------------- */
      // subtitle: ,
      /* -------------------------------- Trailing -------------------------------- */
      // trailing: Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     SvgPicture.asset(
      //       SvgAssets.locationPin,
      //       height: AppSize.s20,
      //     ),
      //     AppSize.s5.width,
      //     Text(
      //       branch.orEmpty(),
      //       style: context.textTheme.bodyMedium,
      //     ),
      //   ],
      // ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Getters                                  */
  /* -------------------------------------------------------------------------- */
  String? get position => AppConstants.isArabic
      ? employee.position?.positionInArabic
      : employee.position?.positionInEnglish;
  String? get branch => employee.branch?.name;
  String get name => AppConstants.isArabic ? employee.arName : employee.enName;
}
