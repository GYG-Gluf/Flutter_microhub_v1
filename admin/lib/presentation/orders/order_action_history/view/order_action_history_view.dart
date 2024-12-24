import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/orders/order_action_history/cubit/order_action_history_cubit.dart';
import 'package:easybook/presentation/orders/order_action_history/cubit/order_action_history_states.dart';
import 'package:easybook/presentation/orders/order_action_history/view/widgets/custom_order_action_history.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderActionHistoryView extends StatelessWidget {
  const OrderActionHistoryView({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderActionHistoryCubit(
        instance(),
      )..getOrderActionHistory(orderId),
      child: const OrdersActionHistoryViewBuilder(),
    );
  }
}

class OrdersActionHistoryViewBuilder extends StatelessWidget {
  const OrdersActionHistoryViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderActionHistoryCubit, OrderActionHistoryStates>(
      builder: (context, state) {
        final cubit = OrderActionHistoryCubit.get(context);

        if (state is OrderActionHistoryLoadingState) {
          return Scaffold(
            body: SafeArea(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  vertical: AppPadding.p40,
                  horizontal: AppPadding.p20,
                ),
                children: [
                  ShimmerHelpers.getFieldShimmer(),
                  SizedBox(height: AppSize.s10),
                  ShimmerHelpers.getFieldShimmer(),
                  SizedBox(height: AppSize.s10),
                  ShimmerHelpers.getFieldShimmer(),
                  SizedBox(height: AppSize.s10),
                  ShimmerHelpers.getFieldShimmer(),
                ],
              ),
            ),
          );
        } else if (state is OrderActionHistoryErrorState) {
          return Scaffold(
            appBar: AppBar(
              leadingWidth: AppSize.s70,
              leading: Padding(
                padding: EdgeInsets.only(
                  right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                  left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                ),
                child: const BackButton(),
              ),
              title: Text(AppStrings.orderActionHistory.tr()),
            ),
            body: Center(
              child: Text(
                state.errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        } else if (state is OrderActionHistorySuccessState) {
          final orderActions = state.orderActions;

          if (orderActions.isEmpty) {
            return Scaffold(
              appBar: AppBar(
                leadingWidth: AppSize.s70,
                leading: Padding(
                  padding: EdgeInsets.only(
                    right:
                        AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                    left:
                        !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                  ),
                  child: const BackButton(),
                ),
                title: Text(AppStrings.gettingOrderHistorySuc.tr()),
              ),
              body: Center(
                child: Text(AppStrings.noOrders.tr()),
              ),
            );
          }

          return Scaffold(
            appBar: AppBar(
              leadingWidth: AppSize.s70,
              leading: Padding(
                padding: EdgeInsets.only(
                  right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                  left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
                ),
                child: const BackButton(),
              ),
              title: Text(AppStrings.order.tr()),
            ),
            body: ListView.builder(
              itemCount: orderActions.length,
              itemBuilder: (context, index) {
                final action = orderActions[index];
                return CustomOrderActionHistory(
                  createdAt: action.createdAt.toLocal().localDateTimeFormat,
                  branch: action.branch,
                  action:
                      AppConstants.isArabic ? action.arAction : action.enAction,
                  userName: action.createdBy!.username,
                  image: action.createdBy!.image,
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
