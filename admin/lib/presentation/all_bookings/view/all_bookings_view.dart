import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/reservation_item_builder.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../cubit/all_bookings_cubit.dart';
import '../cubit/all_bookings_states.dart';

class AllBookingsView extends StatelessWidget {
  const AllBookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AllBookingsCubit(instance())..refresh(),
      child: const _AllBookingsBuilder(),
    );
  }
}

class _AllBookingsBuilder extends StatefulWidget {
  const _AllBookingsBuilder();

  @override
  State<_AllBookingsBuilder> createState() => _AllBookingsBuilderState();
}

class _AllBookingsBuilderState extends State<_AllBookingsBuilder> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      AllBookingsCubit.get(context).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllBookingsCubit, AllBookingsStates>(
      builder: (context, state) {
        final cubit = AllBookingsCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: const Text('كل الحجوزات'),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: cubit.refresh,
              ),
            ],
          ),
          body: Column(
            children: [
              /* ─── Status filter chips ─── */
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p10, vertical: 6),
                  children: [
                    _StatusChip(
                      label: AppStrings.all.tr(),
                      selected: cubit.selectedStatus == null,
                      onTap: () => cubit.setStatus(null),
                    ),
                    ...OrderStatus.values.map(
                      (s) => _StatusChip(
                        label: s.localName,
                        selected: cubit.selectedStatus == s,
                        onTap: () => cubit.setStatus(
                            cubit.selectedStatus == s ? null : s),
                        status: s,
                      ),
                    ),
                  ],
                ),
              ),
              /* ─── Search bar ─── */
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p10, vertical: 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => cubit.setSearch(v),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: AppStrings.searchHere.tr(),
                    labelText: AppStrings.search.tr(),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              cubit.setSearch('');
                            },
                          )
                        : null,
                  ),
                ),
              ),
              /* ─── List ─── */
              Expanded(
                child: state is AllBookingsLoadingState
                    ? const Center(child: CircularProgressIndicator())
                    : state is AllBookingsErrorState
                        ? Center(child: Text(state.message))
                        : cubit.orders.isEmpty
                            ? Center(child: Text(AppStrings.noOrders.tr()))
                            : _GroupedOrdersList(
                                cubit: cubit,
                                scrollController: _scrollController,
                              ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GroupedOrdersList extends StatelessWidget {
  const _GroupedOrdersList({
    required this.cubit,
    required this.scrollController,
  });

  final AllBookingsCubit cubit;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final grouped = cubit.groupedOrders;
    final dateKeys = grouped.keys.toList();

    return CustomScrollView(
      controller: scrollController,
      slivers: [
        for (final dateKey in dateKeys) ...[
          SliverToBoxAdapter(
            child: _DateHeader(dateKey: dateKey, orders: grouped[dateKey]!),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final order = grouped[dateKey]![i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppPadding.p8),
                    child: _BookingCard(
                      order: order,
                      onTap: () => context
                          .push(Routes.orderDetails, extra: order)
                          .then((_) => cubit.refresh()),
                    ),
                  );
                },
                childCount: grouped[dateKey]!.length,
              ),
            ),
          ),
        ],
        if (cubit.loading)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.dateKey, required this.orders});
  final String dateKey;
  final List<ReservationOrder> orders;

  @override
  Widget build(BuildContext context) {
    DateTime? parsed;
    try {
      parsed = DateTime.parse(dateKey);
    } catch (_) {}

    final label = parsed != null ? IntlFormatter.dateFormat(parsed) : dateKey;

    return Container(
      color: ColorManager.lightPrimary,
      padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p15, vertical: AppPadding.p8),
      child: Row(
        children: [
          Text(
            label,
            style: context.textTheme.titleMedium?.copyWith(
              color: ColorManager.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: ColorManager.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${orders.length}',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.order, required this.onTap});
  final ReservationOrder order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final res = order.reservation;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s12),
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.offWhite,
          borderRadius: BorderRadius.circular(AppSize.s12),
          border: Border.all(color: ColorManager.grey1),
        ),
        padding: const EdgeInsets.all(AppPadding.p10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /* ─── QR Code ─── */
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: QrImageView(
                data: order.invoiceNumber,
                version: QrVersions.auto,
                size: 72,
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(width: AppSize.s10),
            /* ─── Details ─── */
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* Invoice + Status row */
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '#${order.invoiceNumber}',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      OrderStatusBuilder(status: order.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  /* Client name */
                  Text(
                    (order.customer?.fullName).orEmpty(),
                    style: context.textTheme.titleLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                  /* Phone */
                  if (order.customer?.phoneNumber != null)
                    Row(
                      children: [
                        const Icon(Icons.phone, size: 13,
                            color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          '${(order.customer?.countryCode).orEmpty()} ${(order.customer?.phoneNumber).orEmpty()}',
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  /* Service name */
                  Text(
                    AppConstants.isArabic
                        ? order.serviceArabic
                        : order.serviceEnglish,
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (res != null) ...[
                    const SizedBox(height: 2),
                    /* Time */
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 13,
                            color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          '${IntlFormatter.timeFormat(res.startTime.toLocal())} - ${IntlFormatter.timeFormat(res.endTime.toLocal())}',
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                  /* Artist */
                  if (order.artist != null)
                    Row(
                      children: [
                        const Icon(Icons.brush, size: 13, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${AppStrings.artist.tr()}: ${AppConstants.isArabic ? (order.artist?.arName).orEmpty() : (order.artist?.enName).orEmpty()}',
                            style: context.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  /* Branch */
                  if (order.branch != null)
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 13,
                            color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            (order.branch?.name).orEmpty(),
                            style: context.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.status,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final OrderStatus? status;

  Color get _chipColor {
    if (!selected) return ColorManager.grey1;
    if (status == null) return ColorManager.primary;
    return _statusColor;
  }

  Color get _statusColor {
    switch (status) {
      case OrderStatus.Completed:
        return ColorManager.blue;
      case OrderStatus.Reviewed:
        return ColorManager.green;
      case OrderStatus.InQueue:
      case OrderStatus.Working:
        return ColorManager.primary;
      case OrderStatus.Canceled:
      case OrderStatus.Refuneded:
        return ColorManager.red;
      case OrderStatus.Pending:
        return ColorManager.indigo;
      case OrderStatus.Abscent:
        return ColorManager.orange;
      default:
        return ColorManager.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? _chipColor : ColorManager.grey1,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? _chipColor : ColorManager.grey2.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : ColorManager.grey3,
            fontSize: 12,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
