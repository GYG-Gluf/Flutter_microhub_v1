import 'package:easybook/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/app_cubit.dart';
import '../../cubit/app_states.dart';

class AdminMainView extends StatelessWidget {
  final int? initialIndex;

  const AdminMainView({super.key, this.initialIndex });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AppCubit(instance())..changeBnbIndex(initialIndex ?? 0),
      child: const _MainView(),
    );
  }
}

class _MainView extends StatefulWidget {
  const _MainView();

  @override
  State<_MainView> createState() => _MainViewState();
}

class _MainViewState extends State<_MainView> {
  // tracks which tab indices have been visited at least once
  final Set<int> _activated = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        final index = cubit.isAdmin || cubit.isAccountant || cubit.isCoordinator
            ? cubit.bnbIndex
            : 0;

        // only build a tab widget the first time it is selected
        _activated.add(index);

        return Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: index,
            children: cubit.adminMainViews.asMap().entries.map((e) {
              return _activated.contains(e.key) ? e.value : const SizedBox.shrink();
            }).toList(),
          ),
          bottomNavigationBar:
              cubit.isAdmin || cubit.isAccountant || cubit.isCoordinator
                  ? BottomNavigationBar(
                      items: cubit.bnbItems,
                      currentIndex: cubit.bnbIndex,
                      onTap: cubit.changeBnbIndex,
                    )
                  : null,
        );
      },
    );
  }
}
