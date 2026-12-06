import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const cardRadius = 12.0;
  static const inputRadius = 10.0;
  static const minTouchTarget = 48.0;
  static const ctaHeight = 52.0;
  static const sheetH = 20.0;
  static const lineGap = 12.0;

  static const screen = EdgeInsets.fromLTRB(md, lineGap, md, 88);
  static const card = EdgeInsets.all(md);
  static const sheet = EdgeInsets.fromLTRB(sheetH, 0, sheetH, md);
}

abstract final class AppColors {
  static const background = Color(0xFFF8F9FA);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE2E8F0);
  static const text = Color(0xFF1E293B);
  static const textMuted = Color(0xFF64748B);
  static const primary = Color(0xFF0F766E);
  static const primarySoft = Color(0xFFCCFBF1);
  static const warning = Color(0xFFD97706);
  static const warningSoft = Color(0xFFFEF3C7);
  static const danger = Color(0xFFDC2626);
  static const dangerSoft = Color(0xFFFEE2E2);
  static const info = Color(0xFF2563EB);
  static const infoSoft = Color(0xFFDBEAFE);
}

abstract final class AppTheme {
  static const _tabular = [FontFeature.tabularFigures()];
  static const _minSize = WidgetStatePropertyAll(Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget));
  static final _btnShape = WidgetStatePropertyAll(
    RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.inputRadius)),
  );

  static OutlineInputBorder _inputBorder(Color c, [double w = 1]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
    borderSide: BorderSide(color: c, width: w),
  );

  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primarySoft,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.textMuted,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      error: AppColors.danger,
      errorContainer: AppColors.dangerSoft,
      onErrorContainer: const Color(0xFF7F1D1D),
      surfaceContainerHigh: const Color(0xFFF1F5F9),
    );
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    TextStyle? tab(TextStyle? t, [FontWeight? w]) => t?.copyWith(fontFeatures: _tabular, fontWeight: w);
    final b = base.textTheme.apply(bodyColor: AppColors.text, displayColor: AppColors.text);
    final text = TextTheme(
      displayLarge: tab(b.displayLarge),
      displayMedium: tab(b.displayMedium),
      displaySmall: tab(b.displaySmall),
      headlineLarge: tab(b.headlineLarge),
      headlineMedium: tab(b.headlineMedium),
      headlineSmall: tab(b.headlineSmall),
      titleLarge: tab(b.titleLarge, FontWeight.w700),
      titleMedium: tab(b.titleMedium, FontWeight.w600),
      titleSmall: tab(b.titleSmall, FontWeight.w600),
      bodyLarge: tab(b.bodyLarge),
      bodyMedium: tab(b.bodyMedium),
      bodySmall: tab(b.bodySmall),
      labelLarge: tab(b.labelLarge),
      labelMedium: tab(b.labelMedium),
      labelSmall: tab(b.labelSmall),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      textTheme: text,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border, space: AppSpacing.md),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: AppSpacing.md),
        border: _inputBorder(AppColors.border),
        enabledBorder: _inputBorder(AppColors.border),
        focusedBorder: _inputBorder(AppColors.primary, 2),
        errorBorder: _inputBorder(AppColors.danger),
        focusedErrorBorder: _inputBorder(AppColors.danger, 2),
        labelStyle: const TextStyle(color: AppColors.textMuted),
        helperStyle: const TextStyle(color: AppColors.textMuted),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(minimumSize: _minSize, shape: _btnShape),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: _minSize,
          shape: _btnShape,
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.border)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(minimumSize: _minSize, shape: _btnShape),
      ),
      iconButtonTheme: const IconButtonThemeData(style: ButtonStyle(minimumSize: _minSize)),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(0, AppSpacing.minTouchTarget)),
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.border)),
          shape: _btnShape,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.primarySoft,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.inputRadius)),
        labelStyle: text.labelLarge,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      dialogTheme: const DialogThemeData(backgroundColor: AppColors.surface, surfaceTintColor: Colors.transparent),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.primarySoft,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelMedium?.copyWith(
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
            color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.textMuted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.textMuted),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
