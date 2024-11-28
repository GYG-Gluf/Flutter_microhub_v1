import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';

import '../../app/app_enums.dart';
import '../../domain/models/backend_models.dart';
import '../../domain/usecases/backend/services/available_services_usecase.dart';
import '../common/widgets/items_selector_field.dart';
import '../reservations/create_reservation/widgets/selected_service_builder.dart';
import '../resources/constants_manager.dart';
import '../resources/strings_manager.dart';
import '../resources/values_manager.dart';

class FiltersView extends StatefulWidget {
  const FiltersView(
      {super.key,
      this.orderStatus,
      this.paymentStatus,
      this.serviceId,
      this.onSelectOrderStatus,
      this.onSelectPaymentStatus});
  final OrderStatus? orderStatus;
  final OrderPaymentStatus? paymentStatus;
  final String? serviceId;
  final Function(OrderStatus?)? onSelectOrderStatus;
  final Function(OrderPaymentStatus?)? onSelectPaymentStatus;

  @override
  State<FiltersView> createState() => _FiltersViewState();
}

class _FiltersViewState extends State<FiltersView> {
  OrderStatus? orderStatus;
  OrderPaymentStatus? paymentStatus;
  String? serviceId;
  @override
  void initState() {
    super.initState();
    orderStatus = widget.orderStatus;
    paymentStatus = widget.paymentStatus;
    serviceId = widget.serviceId;
  }

  /* -------------------------------------------------------------------------- */
  /*                                Order Status                                */
  /* -------------------------------------------------------------------------- */
  changeOrderStatus(OrderStatus? status) {
    widget.onSelectOrderStatus?.call(status);
    setState(() {
      orderStatus = status;
    });
  }

  /* -------------------------------------------------------------------------- */
  /*                               Payment Status                               */
  /* -------------------------------------------------------------------------- */
  changePaymentStatus(OrderPaymentStatus? status) {
    widget.onSelectPaymentStatus?.call(status);
    setState(() {
      paymentStatus = status;
    });
  }

  /* -------------------------------------------------------------------------- */
  /*                               System Service                               */
  /* -------------------------------------------------------------------------- */
  selectService(SystemService? service) {
    setState(() {
      serviceId = service?.id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p20,
          vertical: AppPadding.p40,
        ),
        children: [
          /* -------------------------------------------------------------------------- */
          /*                                  App Bar                                   */
          /* -------------------------------------------------------------------------- */
          AppBar(
            title: Text(AppStrings.filters.tr()),
          ),
          AppSize.s30.height,

          /* -------------------------------------------------------------------------- */
          /*                                Order Status                                */
          /* -------------------------------------------------------------------------- */
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.orderStatus.tr(),
                  style: context.textTheme.titleLarge,
                ),
              ),
              TextButton(
                  onPressed: () => changeOrderStatus(null),
                  child: Text(
                    AppStrings.reset.tr(),
                  ))
            ],
          ),
          AppSize.s10.height,
          _FilterWrapperSelector<OrderStatus>(
            items: OrderStatus.values,
            groupValue: orderStatus,
            onChange: changeOrderStatus,
            labelBuilder: (item) => (item?.localName).orEmpty(),
          ),

          // Padding(
          //   padding: const EdgeInsets.only(bottom: AppPadding.p10),
          //   child: RadioListTile(
          //     value: item.index,
          //     groupValue: orderStatus?.index,
          //     title: Text(item.localName),
          //     onChanged: (_) => changeOrderStatus(item),
          //   ),
          // ),
          AppSize.s30.height,
          /* -------------------------------------------------------------------------- */
          /*                               Payment Status                               */
          /* -------------------------------------------------------------------------- */

          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.orderStatus.tr(),
                  style: context.textTheme.titleLarge,
                ),
              ),
              TextButton(
                  onPressed: () => changePaymentStatus(null),
                  child: Text(
                    AppStrings.reset.tr(),
                  ))
            ],
          ),
          AppSize.s10.height,
          _FilterWrapperSelector<OrderPaymentStatus>(
            items: OrderPaymentStatus.values,
            onChange: changePaymentStatus,
            groupValue: paymentStatus,
            labelBuilder: (item) => (item?.localName).orEmpty(),
          ),
          /* -------------------------------------------------------------------------- */
          /*                              Service Selector                              */
          /* -------------------------------------------------------------------------- */
          /* -------------------------------------------------------------------------- */
          /*                              Services Selector                             */
          /* -------------------------------------------------------------------------- */
          //   _FilterWrapperSelector<SystemService>(
          //   items: OrderPaymentStatus.values,
          //   onChange: changePaymentStatus,
          //   groupValue: paymentStatus,
          //   labelBuilder: (item) => (item?.localName).orEmpty(),
          // ),
          // ItemsFieldSelector<SystemService>(
          //   alignment: CrossAxisAlignment.center,
          //   fieldLabel: AppStrings.selectServices.tr(),
          //   values: availableServices,
          //   selected: [],
          //   textBuilder: (s) => AppConstants.isArabic ? s.arName : s.enName,
          //   onSave: (result) {
          //     // if (result.isNotEmpty &&
          //     //     cubit.reservationObject.offer != null) {
          //     //   cubit.removeSelectedOffer();
          //     // }
          //     // cubit.selectServices(result);
          //   },
          //   selectedBuilder: (context, items) => Column(
          //     children: items
          //         .map(
          //           (service) => ReservationSelectedService(
          //             service: service,
          //             onRemove: () => selectService(null),
          //           ),
          //         )
          //         .toList(),
          //   ),
          // ),
          AppSize.s10.height,
        ],
      ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Avvailable Services                            */
  /* -------------------------------------------------------------------------- */
  List<SystemService> availableServices = [];
  getServices() async {
    PopupsManager.showLoadingDialog();
    final input = ServicesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: "english_Name",
      order: SortType.DESC,
    );

    (await instance<SystemServicesUseCase>().execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        availableServices.addAll(result.items);
      },
    );
  }
}

class _FilterWrapperSelector<T> extends StatelessWidget {
  const _FilterWrapperSelector(
      {super.key,
      required this.items,
      this.groupValue,
      required this.onChange,
      required this.labelBuilder});
  final List<T> items;
  final T? groupValue;
  final void Function(T?) onChange;
  final String Function(T?) labelBuilder;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSize.s10,
      runSpacing: AppSize.s10,
      children: [
        for (var item in items)
          GestureDetector(
            onTap: () => onChange(item),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSize.s20),
                border: Border.all(color: ColorManager.grey1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<T>(
                    value: item,
                    groupValue: groupValue,
                    onChanged: onChange,
                  ),
                  AppSize.s5.width,
                  Text(labelBuilder(item)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
