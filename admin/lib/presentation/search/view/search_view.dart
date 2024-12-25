import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:country_pickers/utils/typedefs.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/search_field.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/backend_models.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../resources/constants_manager.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_states.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(instance()),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatelessWidget {
  const _SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<SearchCubit, SearchStates>(builder: (context, state) {
        final cubit = SearchCubit.get(context);
        return CustomScrollView(
          slivers: [
            /* -------------------------------------------------------------------------- */
            /*                                Search Field                                */
            /* -------------------------------------------------------------------------- */
            SliverAppBar(
              toolbarHeight: AppSize.s90,
              backgroundColor: ColorManager.darkPrimary,
              title: Padding(
                padding: const EdgeInsets.only(bottom: AppPadding.p0),
                child: SearchTextField(
                  autoFocus: true,
                  initialValue: state.filterText,
                  cursorColor: ColorManager.white,
                  hintColor: ColorManager.white,
                  iconColor: ColorManager.white,
                  onChanged: cubit.filterData,
                ),
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                              Loading  Builder                              */
            /* -------------------------------------------------------------------------- */
            if (state is SearchLoadingState)
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 3.1.spMax,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    /* ------------------------------ View Builder ------------------------------ */
                    return ShimmerHelpers.getAddressItemShimmer();
                  },
                ),
              ),
            /* -------------------------------------------------------------------------- */
            /*                               Result Builder                               */
            /* -------------------------------------------------------------------------- */
            if (state is SearchSuccessState) ...[
              /* -------------------------------------------------------------------------- */
              /*                              Customers Builder                             */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(child: AppSize.s10.height),
              if (state.customers.isNotEmpty)
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Text(AppStrings.customers.tr(),
                        style: context.textTheme.titleLarge),
                  ),
                ),
              SliverToBoxAdapter(child: AppSize.s10.height),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 3.1.spMax,
                  ),
                  itemCount: state.customers.length,
                  itemBuilder: (context, index) {
                    /* ------------------------------ View Builder ------------------------------ */
                    return GestureDetector(
                      onTap: () => cubit.getCustomer(
                        context,
                        state.customers[index].phoneNumber,
                      ),
                      child: _CustomerItemBuilder(
                        customer: state.customers[index],
                      ),
                    );
                  },
                ),
              ),
              /* -------------------------------------------------------------------------- */
              /*                               Orders Builder                               */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(child: AppSize.s10.height),
              if (state.orders.isNotEmpty)
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Text(AppStrings.orders.tr(),
                        style: context.textTheme.titleLarge),
                  ),
                ),
              SliverToBoxAdapter(child: AppSize.s10.height),

              /* -------------------------------------------------------------------------- */
              /*                            Orders Builder                            */
              /* -------------------------------------------------------------------------- */
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s20,
                    childAspectRatio: 5.spMax,
                  ),
                  itemCount: state.orders.length,
                  itemBuilder: (context, index) {
                    return ReservationOrderListTime(
                      reservation: state.orders[index],
                      onTap: () {
                        cubit.openOrderDetails(context, state.orders[index].id);
                        // context.push(
                        //   Routes.orderDetails,
                        //   extra: state.orders[index],
                        // );
                      },
                    );
                  },
                ),
              ),
            ]
          ],
        );
      }),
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
