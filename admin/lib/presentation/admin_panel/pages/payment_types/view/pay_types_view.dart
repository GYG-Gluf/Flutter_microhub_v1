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
import '../create_type/view/create_pay_type_view.dart';
import '../cubit/pay_types_cubit.dart';
import '../cubit/pay_types_states.dart';
import '../edit_type/view/edit_pay_type_view.dart';

class PaymentsTypesView extends StatelessWidget {
  const PaymentsTypesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PaymentsTypesCubit(instance())..getPaymentTypes(context),
      child: const _PaymentsTypesViewBuilder(),
    );
  }
}

class _PaymentsTypesViewBuilder extends StatelessWidget {
  const _PaymentsTypesViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentsTypesCubit, PaymentTypesStates>(
      builder: (ctx, state) {
        final cubit = PaymentsTypesCubit.get(ctx);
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
                title: Text(AppStrings.paymentsMethods.tr()),
                actions: [
                  IconButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      barrierColor: ColorManager.primary,
                      builder: (context) => CreatePaymentTypeView(
                        onCreateType: cubit.onAddMethod,
                      ),
                    ),
                    icon: SvgPicture.asset(SvgAssets.cameraPlus),
                  )
                ],
              ),
              AppSize.s30.height,
              /* -------------------------------------------------------------------------- */
              /*                                 Types Title                                */
              /* -------------------------------------------------------------------------- */
              Text(
                AppStrings.methods.tr(),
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
                 if (!cubit.isLoading && cubit.paymentTypes.isEmpty)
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
                      AppStrings.noPaymentTypes.tr(),
                      style: context.textTheme.labelMedium,
                    ),
                  ],
                ),


              ...cubit.paymentTypes.map(
                (type) => AppListTile(
                  arTitle: type.arName,
                  enTitle: type.enName,
                  leadingUrl: type.image,
                  onEdit: (context) => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    barrierColor: ColorManager.primary,
                    builder: (context) => EditPaymentTypeView(
                      type: type,
                      onEditType: cubit.onEditMethod,
                      onDeleteMethod: cubit.onDeleteMethod,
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
