import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/app_cubit.dart';
import '../../cubit/app_states.dart';

class AdminMainView extends StatelessWidget {
  const AdminMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(instance()),
      child: const _MainView(),
    );
  }
}

class _MainView extends StatelessWidget {
  const _MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        return Scaffold(
          extendBody: true,
          /* ------------------------------ Body Builder ------------------------------ */
          body: cubit.isAdmin || cubit.isAccountant
              ? cubit.adminMainViews[cubit.bnbIndex]  
              : cubit.adminMainViews[0],
          /* ----------------------------------- BNB ---------------------------------- */
          bottomNavigationBar: cubit.isAdmin || cubit.isAccountant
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
