import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/trash_cubit.dart';
import '../cubit/trash_states.dart';

class TrashView extends StatelessWidget {
  const TrashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TrashCubit(
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
        instance(),
      )..loadAll(),
      child: const _TrashBody(),
    );
  }
}

class _TrashBody extends StatelessWidget {
  const _TrashBody();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: ColorManager.lightPrimary,
          title: const Text("سلة المحذوفات"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "الفروع"),
              Tab(text: "الموظفون"),
              Tab(text: "الخدمات"),
            ],
          ),
        ),
        body: BlocBuilder<TrashCubit, TrashStates>(
          builder: (context, state) {
            final cubit = TrashCubit.get(context);
            if (state is TrashLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }
            return TabBarView(
              children: [
                _BranchesTab(cubit: cubit),
                _EmployeesTab(cubit: cubit),
                _ServicesTab(cubit: cubit),
              ],
            );
          },
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Branches Tab                                 */
/* -------------------------------------------------------------------------- */

class _BranchesTab extends StatelessWidget {
  const _BranchesTab({required this.cubit});
  final TrashCubit cubit;

  @override
  Widget build(BuildContext context) {
    if (cubit.deletedBranches.isEmpty) {
      return const _EmptyState(message: "لا توجد فروع محذوفة");
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppPadding.p15),
      itemCount: cubit.deletedBranches.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final branch = cubit.deletedBranches[index];
        return _TrashBranchTile(
          branch: branch,
          onRestore: () => cubit.onRestoreBranch(context, branch),
          onHardDelete: () => cubit.onHardDeleteBranch(context, branch),
        );
      },
    );
  }
}

class _TrashBranchTile extends StatelessWidget {
  const _TrashBranchTile({
    required this.branch,
    required this.onRestore,
    required this.onHardDelete,
  });
  final Branch branch;
  final VoidCallback onRestore;
  final VoidCallback onHardDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipOval(
        child: CachedNetworkImage(
          imageUrl: branch.image,
          width: AppSize.s45,
          height: AppSize.s45,
          fit: BoxFit.cover,
          errorWidget: (_, __, ___) =>
              const CircleAvatar(child: Icon(Icons.store)),
        ),
      ),
      title: Text(branch.name),
      subtitle: Text(branch.location, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: _ActionButtons(onRestore: onRestore, onHardDelete: onHardDelete),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                              Employees Tab                                 */
/* -------------------------------------------------------------------------- */

class _EmployeesTab extends StatelessWidget {
  const _EmployeesTab({required this.cubit});
  final TrashCubit cubit;

  @override
  Widget build(BuildContext context) {
    if (cubit.deletedEmployees.isEmpty) {
      return const _EmptyState(message: "لا يوجد موظفون محذوفون");
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppPadding.p15),
      itemCount: cubit.deletedEmployees.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final employee = cubit.deletedEmployees[index];
        return _TrashEmployeeTile(
          employee: employee,
          onRestore: () => cubit.onRestoreEmployee(context, employee),
          onHardDelete: () => cubit.onHardDeleteEmployee(context, employee),
        );
      },
    );
  }
}

class _TrashEmployeeTile extends StatelessWidget {
  const _TrashEmployeeTile({
    required this.employee,
    required this.onRestore,
    required this.onHardDelete,
  });
  final Employee employee;
  final VoidCallback onRestore;
  final VoidCallback onHardDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundImage: CachedNetworkImageProvider(employee.image),
      ),
      title: Text(employee.enName),
      subtitle: Text(employee.arName),
      trailing: _ActionButtons(onRestore: onRestore, onHardDelete: onHardDelete),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Services Tab                                 */
/* -------------------------------------------------------------------------- */

class _ServicesTab extends StatelessWidget {
  const _ServicesTab({required this.cubit});
  final TrashCubit cubit;

  @override
  Widget build(BuildContext context) {
    if (cubit.deletedServices.isEmpty) {
      return const _EmptyState(message: "لا توجد خدمات محذوفة");
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppPadding.p15),
      itemCount: cubit.deletedServices.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final service = cubit.deletedServices[index];
        return _TrashServiceTile(
          service: service,
          onRestore: () => cubit.onRestoreService(context, service),
          onHardDelete: () => cubit.onHardDeleteService(context, service),
        );
      },
    );
  }
}

class _TrashServiceTile extends StatelessWidget {
  const _TrashServiceTile({
    required this.service,
    required this.onRestore,
    required this.onHardDelete,
  });
  final SystemService service;
  final VoidCallback onRestore;
  final VoidCallback onHardDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(AppSize.s8),
        child: CachedNetworkImage(
          imageUrl: service.imageUrl,
          width: AppSize.s50,
          height: AppSize.s50,
          fit: BoxFit.cover,
          errorWidget: (_, __, ___) =>
              const SizedBox(width: 50, height: 50, child: Icon(Icons.spa)),
        ),
      ),
      title: Text(service.arName),
      subtitle: Text(service.enName),
      trailing: _ActionButtons(onRestore: onRestore, onHardDelete: onHardDelete),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                             Shared Widgets                                 */
/* -------------------------------------------------------------------------- */

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.onRestore, required this.onHardDelete});
  final VoidCallback onRestore;
  final VoidCallback onHardDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: "استرداد",
          onPressed: onRestore,
          icon: const Icon(Icons.restore, color: ColorManager.green),
        ),
        IconButton(
          tooltip: "حذف نهائي",
          onPressed: onHardDelete,
          icon: const Icon(Icons.delete_forever, color: ColorManager.red),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
