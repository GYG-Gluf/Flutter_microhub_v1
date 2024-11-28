import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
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
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../domain/models/backend_models.dart';
import '../../common/widgets/app_list_tile.dart';
import '../../common/widgets/items_sliding_selector.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../create_employee/view/create_employee_view.dart';
import '../cubit/employees_cubit.dart';
import '../cubit/employees_states.dart';

class EmployeesView extends StatelessWidget {
  const EmployeesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EmployeesCubit(instance(), instance())..getEmployees()
      // ..getBranches()
      ,
      child: const _EmployeesViewBuilder(),
    );
  }
}

class _EmployeesViewBuilder extends StatelessWidget {
  const _EmployeesViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeesCubit, EmployeesStates>(
      builder: (context, state) {
        final cubit = EmployeesCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */

          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async {
              cubit.onRefresh();
            },
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.employees.tr()),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                /* -------------------------------------------------------------------------- */
                /*                               Branch Selector                              */
                /* -------------------------------------------------------------------------- */

                // SliverToBoxAdapter(
                //   child: ConditionalBuilder(
                //     condition: cubit.loadingBranches,
                //     builder: (context) => Padding(
                //       padding: const EdgeInsets.symmetric(
                //         vertical: AppPadding.p15,
                //         horizontal: AppPadding.p15,
                //       ),
                //       child: ShimmerHelpers.getFieldShimmer(
                //           borderRadius: AppSize.s40),
                //     ),
                //     fallback: (context) => SingleChildScrollView(
                //       padding: const EdgeInsets.symmetric(
                //         vertical: AppPadding.p15,
                //         horizontal: AppPadding.p15,
                //       ),
                //       scrollDirection: Axis.horizontal,
                //       child: ItemsSlidingSelector<Branch>(
                //         children: cubit.availableBranches,
                //         selected: cubit.selectedBranch,
                //         onChange: cubit.onSelectBranch,
                //         textBuilder: (b) => b.name,
                //         selectAll: cubit.selectedBranch == null,
                //         onSelectAll: () => cubit.onSelectBranch(null),
                //       ),
                //     ),
                //   ),
                // ),

                /* -------------------------------------------------------------------------- */
                /*                                 Search Bar                                 */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: TextField(
                      onChanged: cubit.onTextSearch,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Ionicons.search_outline),
                        labelText: AppStrings.search.tr(),
                        hintText: AppStrings.searchHere.tr(),
                        // suffixIcon: IconButton(
                        //   onPressed: () {},
                        //   icon: SvgPicture.asset(
                        //     SvgAssets.filter,
                        //     height: AppSize.s25,
                        //     fit: BoxFit.contain,
                        //   ),
                        // ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),

                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */

                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 5.spMax,
                  ),
                  itemCount: cubit.loadingEmployees
                      ? cubit.employees.length + 3
                      : cubit.employees.length,
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (index >= cubit.employees.length) {
                      return ShimmerHelpers.listTileLoading();
                    }

                    if (index == cubit.employees.length - 1) {
                      cubit.getEmployees();
                    }

                    /* ------------------------------ View Builder ------------------------------ */
                    return EmployeeListTile(
                      employee: cubit.employees[index],
                      onTap: () => context.push(
                        Routes.employee,
                        extra: [
                          cubit.employees[index],
                          cubit.onUpdateEmployee,
                        ],
                      ),
                    );
                  },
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
