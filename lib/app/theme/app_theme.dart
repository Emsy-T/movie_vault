import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// The app's single ThemeData. Movie Vault is dark-only by design (there's
/// no light-mode variant in the UI/UX doc), so this is the only theme the
/// app ships — wire it up in app.dart via `MaterialApp(theme: AppTheme.dark)`.
class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Base colors -------------------------------------------------------
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,

      // Feeds Material's internal color roles (used by widgets that don't
      // read our custom styles directly, e.g. default Checkbox/Switch/
      // Radio colors, default splash/highlight colors).
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        onPrimary: AppColors.onGold,
        secondary: AppColors.goldBright,
        onSecondary: AppColors.onGold,
        surface: AppColors.surfaceCard,
        onSurface: AppColors.textPrimary,
        error: AppColors.danger,
        onError: AppColors.textPrimary,
        outline: AppColors.goldBorder,
      ),

      // Maps our type scale onto Flutter's named TextTheme roles, so any
      // widget using a default Text style (rather than one of our explicit
      // AppTextStyles) still falls back to something on-brand instead of
      // Flutter's generic default.
      textTheme: TextTheme(
        displayLarge: AppTextStyles.detailsTitle,
        headlineMedium: AppTextStyles.pageHeading,
        titleLarge: AppTextStyles.sectionHeading,
        bodyMedium: AppTextStyles.body,
        bodyLarge: AppTextStyles.bodyPrimary,
        labelSmall: AppTextStyles.label,
        labelLarge: AppTextStyles.button,
      ),

      // AppBar --------------------------------------------------------------
      // Screens use a sticky "topbar" (search field + avatar) rather than a
      // traditional AppBar with a centered title, so this stays transparent
      // and unobtrusive — it only really applies to the X/back + title bar
      // pattern used on Account and Manage Profile.
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: AppTextStyles.label.copyWith(
          color: AppColors.textSecondary,
          fontSize: 13,
        ),
      ),

      // Buttons -------------------------------------------------------------
      // NOTE: ElevatedButton's ButtonStyle only supports a solid
      // background, not the gold gradient used on primary buttons in the
      // designs. This gives a correct solid-gold fallback everywhere a
      // plain ElevatedButton is used; for the exact gradient look, build a
      // small PrimaryButton widget (Container with a gradient + InkWell)
      // in a shared widgets folder and use that instead on the primary
      // "Add to Collection" / "Create" / "Save" actions.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.onGold,
          disabledBackgroundColor: AppColors.gold.withValues(alpha: .6),
          disabledForegroundColor: AppColors.onGold.withValues(alpha: .6),
          textStyle: AppTextStyles.button,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md + AppSpacing.xs, // 16
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd + 2), // 12
          ),
          elevation: 0,
        ),
      ),

      // "Cancel" / ghost buttons (Create Collection modal, etc).
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.textSecondary,
          textStyle: AppTextStyles.button,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md + AppSpacing.xs,
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          minimumSize: const Size(
            AppSpacing.iconButtonSize,
            AppSpacing.iconButtonSize,
          ),
        ),
      ),

      // Inputs ---------------------------------------------------------------
      // Covers the search field, Create Collection's name field, and the
      // Manage Profile fields (display name + the locked/disabled email
      // field, which uses the same fill with reduced opacity via `enabled`).
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputFill,
        hintStyle: AppTextStyles.inputHint,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg - 2, // 14
          vertical: AppSpacing.md + 1, // 13
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.goldBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.goldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(
            color: AppColors.goldBorder.withValues(alpha: .5),
          ),
        ),
      ),

      // Cards ------------------------------------------------------------
      // Collection cards, the sync card, empty-state cards.
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.goldBorder),
        ),
      ),

      // Chips --------------------------------------------------------------
      // Genre pills on Title Details — outlined, never filled.
      chipTheme: ChipThemeData(
        backgroundColor: Colors.transparent,
        side: const BorderSide(color: AppColors.goldBorder),
        labelStyle: AppTextStyles.pill,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
      ),

      // Bottom sheet ---------------------------------------------------
      // Add to Collection.
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: AppColors.surfaceElevated,
        modalBarrierColor: Colors.black.withValues(alpha: .6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusSheet),
          ),
        ),
      ),

      // Dialog -----------------------------------------------------------
      // Create Collection / Edit Note centered modals.
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        titleTextStyle: AppTextStyles.sectionHeading,
        contentTextStyle: AppTextStyles.body,
      ),

      // Bottom navigation (mobile) ---------------------------------------
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceElevated,
        selectedItemColor: AppColors.goldBright,
        unselectedItemColor: AppColors.textMuted,
        selectedLabelStyle: AppTextStyles.navLabel,
        unselectedLabelStyle: AppTextStyles.navLabel,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // NavigationBar (Material 3 equivalent, in case that widget is used
      // instead of the classic BottomNavigationBar).
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceElevated,
        indicatorColor: AppColors.goldWash,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.navLabel.copyWith(
            color: selected ? AppColors.goldBright : AppColors.textMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.goldBright : AppColors.textMuted,
          );
        }),
        elevation: 0,
      ),

      // Checkboxes ---------------------------------------------------------
      // Used in the Add to Collection sheet's collection checklist.
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.gold;
          return Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppColors.onGold),
        side: const BorderSide(color: AppColors.goldBorder, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm - 2), // 6
        ),
      ),

      // Divider ------------------------------------------------------------
      dividerTheme: const DividerThemeData(
        color: Color(0x0DFFFFFF), // white at ~5% — the hairline row dividers
        thickness: 1,
        space: 1,
      ),

      // Misc -----------------------------------------------------------
      splashFactory: InkRipple.splashFactory,
      highlightColor: AppColors.goldWash,
      splashColor: AppColors.goldWash,
    );
  }

  /// Standard soft drop shadow for custom cards/sheets that want elevation
  /// beyond what CardTheme provides on its own (Card's `elevation` uses
  /// Material's default shadow, which reads too neutral/gray for this
  /// warm, dark palette). Use via `boxShadow: [AppTheme.cardShadow]` on a
  /// Container/DecoratedBox.
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: .35),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  /// Deeper shadow for sheets/modals specifically (they sit above a dark
  /// scrim, so need more contrast than a card sitting on the page
  /// background).
  static List<BoxShadow> get sheetShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: .55),
      blurRadius: 40,
      offset: const Offset(0, -10),
    ),
  ];
}
