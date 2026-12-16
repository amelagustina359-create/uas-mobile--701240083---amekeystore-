import 'package:flutter/material.dart';

// Warna utama AmeKey Store
const Color warnaGelap = Color(0xFF0F5251);
const Color warnaUtama = Color(0xFF1FA391);
const Color warnaTerang = Color(0xFF7ED8C6);
const Color warnaLatar = Color(0xFFFAF8F3);
const Color warnaMint = Color(0xFFE4F4EF);
const Color warnaPutih = Color(0xFFFFFFFF);
const Color warnaTeks = Color(0xFF526B66);

/// Tema utama aplikasi AmeKey Store.
ThemeData buatTema() {
  final skemaWarna = ColorScheme.fromSeed(
    seedColor: warnaUtama,
    brightness: Brightness.light,
  ).copyWith(
    primary: warnaUtama,
    onPrimary: warnaPutih,
    secondary: warnaTerang,
    onSecondary: warnaGelap,
    surface: warnaPutih,
    onSurface: warnaGelap,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: skemaWarna,
    scaffoldBackgroundColor: warnaLatar,

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: warnaLatar,
      foregroundColor: warnaGelap,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: warnaGelap,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

    // Teks
    textTheme: const TextTheme(
      headlineSmall: TextStyle(color: warnaGelap, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(color: warnaGelap, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: warnaGelap, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(color: warnaGelap),
      bodyMedium: TextStyle(color: warnaTeks),
      bodySmall: TextStyle(color: warnaTeks),
    ),

    // Tombol utama
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: warnaUtama,
        foregroundColor: warnaPutih,
        disabledBackgroundColor: warnaMint,
        disabledForegroundColor: warnaTeks,
        minimumSize: const Size.fromHeight(50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),

    // Tombol outline
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: warnaGelap,
        side: const BorderSide(color: warnaTerang),
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    // Tombol teks
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: warnaUtama),
    ),

    // Kolom input
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: warnaPutih,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: warnaMint),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: warnaMint),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: warnaUtama, width: 1.5),
      ),
    ),

    // Kartu
    cardTheme: CardThemeData(
      color: warnaPutih,
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: warnaMint),
      ),
    ),

    // Navigasi bawah
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: warnaPutih,
      indicatorColor: warnaMint,
      elevation: 0,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: warnaGelap,
            fontWeight: FontWeight.bold,
          );
        }
        return const TextStyle(color: warnaTeks);
      }),
    ),

    // Tab
    tabBarTheme: const TabBarThemeData(
      labelColor: warnaGelap,
      unselectedLabelColor: warnaTeks,
      indicatorColor: warnaUtama,
      labelStyle: TextStyle(fontWeight: FontWeight.bold),
    ),

    // Ikon
    iconTheme: const IconThemeData(color: warnaGelap),

    // Checkbox
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return warnaUtama;
        }
        return warnaPutih;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    ),
  );
}
