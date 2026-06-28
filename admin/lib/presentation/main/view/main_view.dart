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

class _MainView extends StatelessWidget {
  const _MainView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        return Scaffold(
          extendBody: true,
          /* ------------------------------ Body Builder ------------------------------ */
          // IndexedStack: يحافظ على كل tabs حية → الـ cubits مبتتعملش تاني على كل تبديل tab
          body: IndexedStack(
            index: cubit.isAdmin || cubit.isAccountant || cubit.isCoordinator
                ? cubit.bnbIndex
                : 0,
            children: cubit.adminMainViews,
          ),
          /* ----------------------------------- BNB ---------------------------------- */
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
