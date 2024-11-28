import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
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
import '../cubit/customers_cubit.dart';
import '../cubit/customers_states.dart';

class CustomersView extends StatelessWidget {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomersCubit(
        instance(),
        instance(),
        instance(),
      )
        // ..getBranches()
        ..getCustomers(),
      child: const _CustomersViewBuilder(),
    );
  }
}

class _CustomersViewBuilder extends StatelessWidget {
  const _CustomersViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomersCubit, CustomersStates>(
      builder: (context, state) {
        final cubit = CustomersCubit.get(context);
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
                    title: Text(AppStrings.customers.tr()),
                  ),
                ),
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

                if (!cubit.loadingCustomers && cubit.customers.isEmpty)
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
                          AppStrings.noCustomers.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),

                /* -------------------------------------------------------------------------- */
                /*                              Customers Builder                             */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 3.1.spMax,
                    ),
                    itemCount: cubit.loadingCustomers
                        ? cubit.customers.length + 3
                        : cubit.customers.length,
                    itemBuilder: (context, index) {
                      /* ----------------------------- Loading Handler ---------------------------- */
                      if (index >= cubit.customers.length) {
                        return ShimmerHelpers.listTileLoading();
                      }

                      if (index == cubit.customers.length - 1) {
                        cubit.getCustomers();
                      }

                      /* ------------------------------ View Builder ------------------------------ */
                      return GestureDetector(
                        onTap: () => cubit.getCustomerDetails(
                          context,
                          cubit.customers[index],
                        ),
                        child: _CustomerItemBuilder(
                          customer: cubit.customers[index],
                        ),
                      );
                    },
                  ),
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

class _CustomerItemBuilder extends StatelessWidget {
  const _CustomerItemBuilder({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p10),
      decoration: BoxDecoration(
        border: Border.all(color: ColorManager.offWhite),
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(),
            title: Text(customer.fullName),
            subtitle: Text("${customer.countryCode} ${customer.phoneNumber}"),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  customer.orderCount.toString(),
                  style: context.textTheme.headlineSmall,
                ),
                Text(
                  AppStrings.reservations.tr(),
                  style: context.textTheme.labelMedium,
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                CupertinoIcons.calendar,
                size: AppSize.s17,
                color: ColorManager.red,
              ),
              AppSize.s10.width,
              ConditionalBuilder(
                condition: customer.dateOfBirth.year != 1,
                builder: (context) => Text(
                  IntlFormatter.dateFormat(customer.dateOfBirth),
                  style: context.textTheme.labelMedium,
                ),
                fallback: (context) => Text("-- : -- : --"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
