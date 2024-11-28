import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../cubit/rootosh_cubit.dart';
import '../cubit/rootosh_states.dart';

class ServiceRootoshView extends StatelessWidget {
  const ServiceRootoshView({super.key, required this.service});
  final SystemService service;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ServiceRootoshCubit(service, instance())..getServiceRootosh(),
      child: const _ServiceRootoshViewBuilder(),
    );
  }
}

class _ServiceRootoshViewBuilder extends StatelessWidget {
  const _ServiceRootoshViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceRootoshCubit, ServiceRootoshStates>(
        builder: (context, state) {
      final cubit = ServiceRootoshCubit.get(context);
      return Scaffold(
        /* -------------------------------------------------------------------------- */
        /*                                    Body                                    */
        /* -------------------------------------------------------------------------- */
        body: CustomScrollView(
          slivers: [
            /* -------------------------------------------------------------------------- */
            /*                                   App Bar                                  */
            /* -------------------------------------------------------------------------- */
            SliverAppBar(
              title: Text(AppStrings.rootosh.tr()),
              actions: [
                // TextButton(
                //   onPressed: () => context.push(
                //     Routes.createServiceRootosh,
                //     extra: [
                //       cubit.service,
                //       cubit.onCreateServiceRootosh,
                //     ],
                //   ),
                //   child: Text("${AppStrings.addRootosh.tr()}?"),
                // ),
              ],
            ),
            SliverToBoxAdapter(child: AppSize.s20.height),

            // /* -------------------------------------------------------------------------- */
            // /*                                Search Field                                */
            // /* -------------------------------------------------------------------------- */
            // SliverToBoxAdapter(
            //   child: TextField(
            //     decoration: InputDecoration(
            //       hintText: AppStrings.searchHere.tr(),
            //       labelText: AppStrings.search.tr(),
            //       prefixIcon: const Icon(Ionicons.search_outline),
            //       suffixIcon: IconButton(
            //         onPressed: () {},
            //         icon: SvgPicture.asset(
            //           SvgAssets.filter,
            //           height: AppSize.s25,
            //           fit: BoxFit.contain,
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            // SliverToBoxAdapter(child: AppSize.s30.height),
            /* -------------------------------------------------------------------------- */
            /*                                 List Title                                 */
            /* -------------------------------------------------------------------------- */
            SliverToBoxAdapter(
              child: Text(
                AppStrings.rootoshList.tr(),
                style: context.textTheme.headlineSmall,
              ),
            ),
            SliverToBoxAdapter(child: AppSize.s20.height),

            /* -------------------------------------------------------------------------- */
            /*                              ServiceRootosh Builder                              */
            /* -------------------------------------------------------------------------- */
            SliverGrid.extent(
              maxCrossAxisExtent: AppSize.s500,
              crossAxisSpacing: AppSize.s30,
              mainAxisSpacing: AppSize.s15,
              childAspectRatio:
                  cubit.loadingServiceRootosh ? 3.9.spMax : 7.spMax,
              children: List.generate(
                cubit.loadingServiceRootosh
                    ? cubit.availableServiceRootosh.length + 6
                    : cubit.availableServiceRootosh.length,
                (index) => index > cubit.availableServiceRootosh.length - 1
                    ? ShimmerHelpers.getServiceItemShimmer()
                    : _ServiceItemBuilder(
                        rootosh: cubit.availableServiceRootosh[index],
                        onTap: () => context.push(
                          Routes.editServiceRootosh,
                          extra: [
                            cubit.service,
                            cubit.availableServiceRootosh[index],
                            cubit.onEditServiceRootosh,
                          ],
                        ),
                      ),
              ),
            ),
            SliverSafeArea(
              sliver: SliverToBoxAdapter(child: AppSize.s10.height),
            ),
          ]
              .map(
                (child) => SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p15,
                  ),
                  sliver: child,
                ),
              )
              .toList(),
        ),
      );
    });
  }
}

class _ServiceItemBuilder extends StatelessWidget {
  const _ServiceItemBuilder(
      {super.key, required this.rootosh, required this.onTap});
  final Rootosh rootosh;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      shape: const RoundedRectangleBorder(),
      /* -------------------------------------------------------------------------- */
      /*                                   Leading                                  */
      /* -------------------------------------------------------------------------- */
      leading: Container(
        padding: const EdgeInsets.all(AppPadding.p10),
        decoration: BoxDecoration(
          color: ColorManager.offWhite,
          borderRadius: BorderRadius.circular(AppSize.s5),
        ),
        child: SvgPicture.asset(SvgAssets.sparkle),
      ),
      /* -------------------------------------------------------------------------- */
      /*                                    Title                                   */
      /* -------------------------------------------------------------------------- */
      title: Text.rich(
        TextSpan(
            text: "${rootosh.enName} - ",
            style: context.textTheme.titleMedium,
            children: [
              TextSpan(
                text: rootosh.arName,
                style: context.textTheme.titleMedium?.copyWith(
                  fontFamily: FontConstants.cairo,
                ),
              ),
            ]),
      ),
      /* -------------------------------------------------------------------------- */
      /*                                  Sub Title                                 */
      /* -------------------------------------------------------------------------- */
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            rootosh.description,
          ),
        ],
      ),
    );
  }
}
