import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
// import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:ticket_widget/ticket_widget.dart';

import '../../../domain/models/backend_models.dart';
import '../../reservations/reservation_details/widgets/reservation_service_builder.dart';
import '../../resources/constants_manager.dart';
import '../../resources/values_manager.dart';
import '../cubit/ticket_cubit.dart';
import '../cubit/ticket_states.dart';

class TicketView extends StatelessWidget {
  const TicketView({
    super.key,
    required this.receipt,
  });
  final OrderReceipt receipt;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TicketCubit(receipt),
      child: _TicketViewBuilder(),
    );
  }
}

class _TicketViewBuilder extends StatelessWidget {
  const _TicketViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TicketCubit, TicketStates>(builder: (context, state) {
      var cubit = TicketCubit.get(context);
      return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorManager.primary,
          leading: BackButton(
              color: ColorManager.backgroundColor,
              onPressed: () => context.pushReplacement(
                    Routes.adminMain,
                    extra: 1,
                  )),
        ),
        body: Directionality(
          textDirection: ui.TextDirection.ltr,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.7, 1],
                colors: [
                  ColorManager.primary,
                  ColorManager.backgroundColor,
                ],
              ),
            ),
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Scaffold(
                  backgroundColor: Colors.transparent,
                  body: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppPadding.p10),
                    child: Center(
                      child: TicketWidget(
                        height: MediaQuery.sizeOf(context).height,
                        width: AppConstants.maxScreenWidth - 50,
                        margin: const EdgeInsets.symmetric(
                            horizontal: AppMargin.m10),
                        isCornerRounded: true,
                        child: ListView(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppPadding.p30,
                            horizontal: AppPadding.p20,
                          ),
                          children: [
                            /* ---------------------------------- Icon ---------------------------------- */
                            Center(
                              child: SvgPicture.asset(
                                SvgAssets.success,
                                height: AppSize.s100,
                              ),
                            ),
                            AppSize.s30.height,
                            /* -------------------------------- Order Id -------------------------------- */
                            Text(
                              "Order",
                              textAlign: TextAlign.center,
                            ),
                            AppSize.s10.height,
                            Text(
                              (cubit.receipt.order?.invoiceNumber).orEmpty(),
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineSmall
                                  ?.copyWith(color: ColorManager.primary),
                            ),
                            AppSize.s30.height,
                            /* ------------------------------- Recipe Type ------------------------------ */
                            Text(
                              "ACCOUNTANT RECIPE",
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineSmall,
                            ),
                            AppSize.s10.height,
                            /* --------------------------------- Message -------------------------------- */
                            if (cubit.getMessage().length == 3)
                              Directionality(
                                textDirection: ui.TextDirection.rtl,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: AppPadding.p20),
                                  child: Text.rich(
                                    textAlign: TextAlign.center,
                                    TextSpan(
                                      text: cubit.getMessage()[0],
                                      style: context.textTheme.labelMedium
                                          ?.copyWith(height: 2),
                                      children: [
                                        TextSpan(
                                          text: "\n${cubit.getMessage()[1]}\n",
                                          style: context.textTheme.titleLarge,
                                        ),
                                        TextSpan(
                                          text: cubit.getMessage()[2],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            if (cubit.getMessage().length == 1)
                              Text(
                                cubit.receipt.message,
                                textAlign: TextAlign.center,
                                style: context.textTheme.titleMedium,
                              ),
                            AppSize.s30.height,
                            if (cubit.receipt.showPrices) ...[
                              /* ------------------------------ Total Payment ----------------------------- */
                              Text(
                                cubit.isRefund
                                    ? "Total Refund"
                                    : "Total Payment",
                                textAlign: TextAlign.center,
                                style: context.textTheme.titleSmall,
                              ),
                              AppSize.s20.height,
                              /* ------------------------------- Total Pice ------------------------------- */
                              Text(
                                "${cubit.receipt.services.fold(0.0, (sum, service) => sum + service.price)} SAR",
                                textAlign: TextAlign.center,
                                style: context.textTheme.titleLarge!.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                  decorationStyle: TextDecorationStyle.solid,
                                  decorationColor: ColorManager.grey3,
                                ),
                              ),
                              Text("${cubit.totalPaymentValue} SAR",
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.headlineMedium),
                              AppSize.s40.height,
                            ],
                            /* ---------------------------- Services Builder ---------------------------- */
                            if (cubit.receipt.services.isNotEmpty &&
                                !cubit.isRefund) ...[
                              Text(
                                "Services",
                                textAlign: TextAlign.start,
                                style: context.textTheme.titleSmall,
                              ),
                              AppSize.s10.height,
                              ...(cubit.receipt.services).map(
                                (service) => ReservationServiceBuilder(
                                  service: service,
                                  showImage: false,
                                  enOnly: true,
                                  showPrice: cubit.totalPaymentValue != 0 &&
                                      cubit.receipt.showPrices,
                                ),
                              ),
                              AppSize.s20.height,
                            ],

                            /* -------------------------------------------------------------------------- */
                            /*                                   QR Code                                  */
                            /* -------------------------------------------------------------------------- */
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: AppPadding.p20),
                                child: QrImageView(
                                  data: cubit.receipt.order!.id,
                                  size: AppSize.s100,
                                ),
                              ),
                            ),

                            /* -------------------------------------------------------------------------- */
                            /*                               Download Button                              */
                            /* -------------------------------------------------------------------------- */
                            AppButton(
                              background:
                                  ColorManager.backgroundColor.withValues(alpha: 0.5),
                              textColor: ColorManager.primary,
                              text: AppStrings.download.tr(),
                              onPressed: cubit.downloadPdf,
                            ),
                            AppSize.s10.height,
                            AppButton(
                              background: ColorManager.blue.withValues(alpha: 0.2),
                              textColor: ColorManager.blue,
                              text: AppStrings.share.tr(),
                              onPressed: cubit.sharePdf,
                            ),
                            AppSize.s20.height,
                            /* ----------------------------- Remaining Part ----------------------------- */
                            if (cubit.receipt.showPrices && !cubit.isRefund)
                              Row(
                                children: [
                                  if (cubit.discount != 0)
                                    Expanded(
                                      child: Text.rich(
                                        TextSpan(
                                          text: "Discount  ",
                                          style: context.textTheme.titleLarge,
                                          children: [
                                            TextSpan(
                                              text: "${cubit.discount} SAR",
                                              style: context
                                                  .textTheme.titleLarge
                                                  ?.copyWith(
                                                      color: ColorManager.red),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        text: "Paid  ",
                                        style: context.textTheme.titleLarge,
                                        children: [
                                          TextSpan(
                                            text:
                                                "${cubit.receipt.totalPayment - cubit.receipt.remaining} SAR",
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                                    color:
                                                        ColorManager.primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text.rich(
                                      textAlign: TextAlign.end,
                                      TextSpan(
                                        text: "Remaining  ",
                                        style: context.textTheme.titleLarge,
                                        children: [
                                          TextSpan(
                                            text:
                                                "${cubit.receipt.remaining} SAR",
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                                    color:
                                                        ColorManager.primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            AppSize.s20.height,
                            /* -------------------------------------------------------------------------- */
                            /*                              Reservation date                              */
                            /* -------------------------------------------------------------------------- */
                            if (!cubit.isRefund) ...[
                              Text(
                                "Starts",
                                textAlign: TextAlign.center,
                                style: context.textTheme.titleSmall,
                              ),
                              AppSize.s5.height,
                              /* ------------------------------- Total Pice ------------------------------- */
                              Text(
                                cubit.receipt.orderDate
                                    .toLocal()
                                    .enDateTimeFormat,
                                textAlign: TextAlign.center,
                                style: context.textTheme.titleLarge,
                              ),
                              AppSize.s20.height,
                            ],
                            Text(
                              "Generated At",
                              textAlign: TextAlign.center,
                              style: context.textTheme.titleSmall,
                            ),
                            AppSize.s5.height,
                            /* ------------------------------- Total Pice ------------------------------- */
                            Text(
                              cubit.receipt.generatedAt
                                  .toLocal()
                                  .enDateTimeFormat,
                              textAlign: TextAlign.center,
                              style: context.textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (cubit.showLottie)
                  LottieBuilder.asset(
                    LottieAssets.congratulations,
                    repeat: false,
                    onLoaded: (_) {
                      Future.delayed(
                        const Duration(seconds: 2),
                        cubit.hideLottie,
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
