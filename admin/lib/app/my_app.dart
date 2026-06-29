import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/foundation.dart'; // تم إضافة هذا السطر للويب
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../presentation/cubit/app_cubit.dart';
import '../presentation/notifications/cubit/notifications_cubit.dart';
import '../presentation/notifications/cubit/notifications_states.dart';
import '../presentation/resources/constants_manager.dart';
import '../presentation/resources/routes_manager.dart';
import '../presentation/resources/theme_manager.dart';
import 'app_enums.dart';
import 'app_preferences.dart';

class MyApp extends StatefulWidget {
  // ignore: empty_constructor_bodies
  MyApp._internal() {}

  static final MyApp _instance = MyApp._internal();

  factory MyApp() => _instance;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AppPreferences _preferences = instance<AppPreferences>();
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();
    // تم تعديل هذا السطر لحل مشكلة الشاشة الحمراء على الويب
    if (!kIsWeb && Platform.isIOS) {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: [SystemUiOverlay.top],
      );
    }

    _preferences.init();
    // /* ------------------------------ Set App Local ----------------------------- */
    // context.setLocale(_preferences.getLocale());
    // AppConstants.isArabic = _preferences.isArabic;

    /* ------------------------------ Set App Local ----------------------------- */
    bool expiredToken = true;
    try {
      expiredToken = JwtDecoder.isExpired(_preferences.token);
    } catch (_) {}

    if (expiredToken) {
      _preferences.setToken("");
      _preferences.init();
      RouteGenerator.initRoute = Routes.auth;
    } else {
      final userRole = JwtDecoder.tryDecode(_preferences.token)?["role"];

      if (userRole != null) {
        for (var item in UserRole.values) {
          if (item.name == userRole) {
            Constants.role = item;
            break;
          }
        }

        if ((Constants.role == UserRole.ADMIN ||
            Constants.role == UserRole.SUPERADMIN ||
            Constants.role == UserRole.ARTISTMANAGER ||
            Constants.role == UserRole.ACCOUNTANT ||
            Constants.role == UserRole.COORDINATOR)) {
          RouteGenerator.initRoute = Routes.adminMain;
        } else {
          RouteGenerator.initRoute = Routes.auth;
        }
      }
    }
  }

  @override
  void didChangeDependencies() {
    _preferences.init();
    /* ------------------------------ Set App Local ----------------------------- */
    context.setLocale(_preferences.getLocale());
    AppConstants.isArabic = _preferences.isArabic;

    // /* ---------------------- Initialize Screen Diemntions ---------------------- */
    _size = MediaQuery.sizeOf(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    Constants.baseUrl = dotenv.get('BASE_URL');

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AppCubit(instance()),
        ),
        BlocProvider(
          create: (context) => NotificationsCubit()..initNotifications(),
        ),
      ],
      child: BlocConsumer<NotificationsCubit, NotificationsStates>(
          listener: (context, state) {
            if (state is NotificationReceivedState) {
              EasyLoading.showToast(
                '${state.title}\n${state.body}',
                duration: const Duration(seconds: 6),
                toastPosition: EasyLoadingToastPosition.top,
              );
            }
          },
          builder: (context, state) {
        return ScreenUtilInit(
          designSize: _size,
          minTextAdapt: true,
          splitScreenMode: true,
          useInheritedMediaQuery: true,
          /* ------------------------------- App Builder ------------------------------ */
          builder: (context, child) => MaterialApp.router(
            debugShowCheckedModeBanner:
                Constants.currentFlavor == "production" ? false : true,
            routerConfig: RouteGenerator.router,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: ThemeMode.light,
            builder: EasyLoading.init(),
          ),
        );
      }),
    );
  }
}