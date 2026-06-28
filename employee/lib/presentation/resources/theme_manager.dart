import 'package:easy_localization/easy_localization.dart'; // ignore: unused_import
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path/path.dart'; // ignore: unused_import

import 'color_manager.dart';
import 'constants_manager.dart';
import 'font_manager.dart';
import 'styles_manager.dart';
import 'values_manager.dart';

/* -------------------------------------------------------------------------- */
/*                                 Light Theme                                */
/* -------------------------------------------------------------------------- */
ThemeData get lightTheme => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: ColorManager.white,
      disabledColor: ColorManager.black,

      /* -------------------------------------------------------------------------- */
      /*                                Color Scheme                                */
      /* -------------------------------------------------------------------------- */
      colorScheme: const ColorScheme.light(
        primary: ColorManager.primary,
        surface: ColorManager.white,
        onSurface: ColorManager.grey3,
        outline: Color(0xFFE2E1E1),
      ),

      popupMenuTheme: const PopupMenuThemeData(
        position: PopupMenuPosition.under,
        color: ColorManager.black,
      ),

      menuButtonTheme: MenuButtonThemeData(
        style: MenuItemButton.styleFrom(
          backgroundColor: ColorManager.grey1,
          textStyle: getRegularStyle(
            color: ColorManager.black,
            fontSize: FontSize.s15.sp,
            fontFamily: FontConstants.poppinsFamily,
          ),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                           Floating Action Button                           */
      /* -------------------------------------------------------------------------- */
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        extendedTextStyle: getMediumStyle(
          color: ColorManager.white,
          fontSize: FontSize.s16.sp,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                                   App Bar                                  */
      /* -------------------------------------------------------------------------- */
      appBarTheme: AppBarTheme(
        backgroundColor: ColorManager.white,
        surfaceTintColor: ColorManager.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: ColorManager.transparent,
        ),
        titleTextStyle: getMediumStyle(
          color: ColorManager.black,
          fontSize: FontSize.s22.sp,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                                 Icon Button                                */
      /* -------------------------------------------------------------------------- */

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          padding: EdgeInsets.zero,
          iconSize: AppSize.s20,
          fixedSize: const Size(AppSize.s45, AppSize.s45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s10),
          ),
          side: const BorderSide(color: ColorManager.grey1, width: AppSize.s3),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Text Theme Data                              */
      /* -------------------------------------------------------------------------- */
      textTheme: TextTheme(
        /* --------------------------------- Display -------------------------------- */
        displayLarge: getSemiBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s54.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        displayMedium: getBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s45.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        /* -------------------------------- Headline -------------------------------- */
        headlineLarge: getBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s35.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        headlineMedium: getBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s27.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        headlineSmall: getSemiBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s20.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        /* ---------------------------------- Title --------------------------------- */
        titleLarge: getSemiBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s15.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        titleMedium: getRegularStyle(
          color: ColorManager.black,
          fontSize: FontSize.s15.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        titleSmall: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s14.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),

        /* ---------------------------------- Body ---------------------------------- */
        bodyMedium: getMediumStyle(
          color: ColorManager.black,
          fontSize: FontSize.s14.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        bodySmall: getMediumStyle(
          color: ColorManager.black,
          fontSize: FontSize.s12.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        /* ---------------------------------- Label --------------------------------- */
        labelLarge: getBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s13.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        labelMedium: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s12.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        labelSmall: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s10.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                                 Icons Theme                                */
      /* -------------------------------------------------------------------------- */
      iconTheme: const IconThemeData(
        color: ColorManager.black,
      ),

      /* -------------------------------------------------------------------------- */
      /*                                Bottom Sheet                                */
      /* -------------------------------------------------------------------------- */
      bottomSheetTheme: const BottomSheetThemeData(
        clipBehavior: Clip.antiAlias,
        dragHandleColor: ColorManager.grey2,
        constraints: BoxConstraints(maxWidth: AppConstants.maxScreenWidth),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSize.s30),
          ),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                               List Tile Theme                              */
      /* -------------------------------------------------------------------------- */

      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s10),
          side:
              const BorderSide(color: ColorManager.offWhite, width: AppSize.s2),
        ),
        titleTextStyle: getSemiBoldStyle(
          color: ColorManager.black,
          fontSize: FontSize.s15.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
        subtitleTextStyle: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s12.sp,
          fontFamily: FontConstants.poppinsFamily,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                                 Badge Theme                                */
      /* -------------------------------------------------------------------------- */
      badgeTheme: const BadgeThemeData(
        alignment: Alignment.bottomRight,
        padding: EdgeInsets.all(AppPadding.p0),
        largeSize: AppSize.s17,
        backgroundColor: ColorManager.transparent,
      ),

      /* -------------------------------------------------------------------------- */
      /*                            Bottom Navigation BAr                           */
      /* -------------------------------------------------------------------------- */
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: ColorManager.grey,
        unselectedItemColor: ColorManager.grey,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        backgroundColor: ColorManager.white,
        selectedIconTheme: const IconThemeData(
          color: ColorManager.white,
        ),
        selectedLabelStyle: getRegularStyle(
          fontSize: FontSize.s11.sp.sp,
          color: ColorManager.grey,
          height: AppSize.s2,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Expanstion Tile                              */
      /* -------------------------------------------------------------------------- */
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: ColorManager.lightPrimary,
        collapsedBackgroundColor: ColorManager.grey1,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: ColorManager.offWhite),
          borderRadius: BorderRadius.circular(AppSize.s20),
        ),
        collapsedShape: RoundedRectangleBorder(
          side: BorderSide(
            color: ColorManager.lightPrimary.withValues(alpha: 0.1),
          ),
          borderRadius: BorderRadius.circular(AppSize.s20),
        ),
        childrenPadding: const EdgeInsets.symmetric(horizontal: AppMargin.m10),
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Material Button                              */
      /* -------------------------------------------------------------------------- */
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(AppSize.s400, AppSize.s55),
          backgroundColor: ColorManager.white,
          elevation: AppSize.s0,
          shadowColor: Colors.transparent,
          overlayColor: ColorManager.grey3,
          disabledBackgroundColor: const Color.fromARGB(255, 204, 205, 207),
          textStyle: getMediumStyle(
            color: ColorManager.white,
            fontSize: FontSize.s16.sp,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                              Text Button Theme                             */
      /* -------------------------------------------------------------------------- */
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(AppPadding.p5),
          overlayColor: ColorManager.transparent,
          textStyle: getSemiBoldStyle(
            color: ColorManager.primary,
            fontSize: FontSize.s13.sp,
          ),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                               Outlined Button                              */
      /* -------------------------------------------------------------------------- */
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(AppPadding.p2),
          side: const BorderSide(color: ColorManager.primary),
          textStyle: getSemiBoldStyle(
            color: ColorManager.primary,
            fontSize: FontSize.s20.sp,
          ),
          iconColor: ColorManager.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s10),
          ),
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                              Segmented Button                              */
      /* -------------------------------------------------------------------------- */
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          side: const BorderSide(color: ColorManager.offWhite),
          backgroundColor: ColorManager.grey1,
          foregroundColor: ColorManager.grey,
          selectedForegroundColor: ColorManager.primary,
          selectedBackgroundColor: ColorManager.white,
        ),
      ),

      /* -------------------------------------------------------------------------- */
      /*                          Input Fields Decorations                          */
      /* -------------------------------------------------------------------------- */
      // input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        constraints:
            const BoxConstraints(maxWidth: AppConstants.maxScreenWidth),
        // floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(vertical: AppPadding.p15),

        labelStyle: getRegularStyle(
          color: ColorManager.grey3,
          fontSize: FontSize.s15.sp,
        ),
        hintStyle: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s15.sp,
        ),
        errorStyle: getRegularStyle(
          color: ColorManager.red,
        ),
        prefixStyle: getRegularStyle(
          color: ColorManager.grey2,
          fontSize: FontSize.s15.sp,
        ),

        prefixIconColor: ColorManager.grey2,
        suffixIconColor: ColorManager.grey2,

        // border
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            width: AppSize.s1,
            color: ColorManager.red,
          ),
        ),

        focusedBorder: const UnderlineInputBorder(
          // gapPadding: 50,
          borderSide: BorderSide(
            color: ColorManager.primary,
          ),
        ),
        disabledBorder: const UnderlineInputBorder(
          // gapPadding: 50,
          borderSide: BorderSide(
            color: ColorManager.grey1,
          ),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: ColorManager.grey1,
            width: AppSize.s1_5,
          ),
        ),

        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            width: AppSize.s1,
            color: ColorManager.red,
          ),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorManager.offWhite,
          ),
        ),
      ),
    );

/* -------------------------------------------------------------------------- */
/*                                 Dark Theme                                 */
/* -------------------------------------------------------------------------- */
ThemeData get darkTheme => ThemeData.dark();
