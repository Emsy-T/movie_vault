import 'package:flutter/material.dart';

/// Static color palette for Movie Vault's design system: a dark, warm, "cinematic vault" aesthetic — near-black backgrounds, a muted gold accent, and warm off-white text (never pure white/black, which would read as clinical rather than cinematic).

class AppColors {
  AppColors._();

  /// The base app/page background. Warm near-black, not pure black.
  static const Color background = Color(0xFF15100C);

  /// Elevated surfaces that sit above the background: bottom nav bar,
  /// sidebar (desktop), bottom sheets, modals.
  static const Color surfaceElevated = Color(0xFF1E1712);

  /// Card surfaces: collection cards, the sync card, empty-state cards.
  static const Color surfaceCard = Color(0xFF221B15);

  /// Fill color for text inputs and search fields.
  static const Color inputFill = Color(0xFF1A140F);

  // ---------------------------------------------------------------------
  // Gold accent family — the app's single accent hue at different
  // strengths/opacities, used for buttons, active states, and emphasis
  // ---------------------------------------------------------------------

  /// Primary gold — solid buttons, active nav/tab indicators.
  static const Color gold = Color(0xFFD9A83C);

  /// Brighter gold — used sparingly for headings/emphasis text
  /// (e.g. the "Movie Vault" wordmark, sync timestamp).
  static const Color goldBright = Color(0xFFE8C468);

  /// Gold at ~45% opacity — used for icons in empty states (present but
  /// clearly inactive/muted, e.g. the heart icon in "No favorites yet").
  static const Color goldDim = Color(0x73D9A83C);

  /// Gold at ~28% opacity — the standard hairline border color used on
  /// inputs, pills, cards, and dividers throughout the app.
  static const Color goldBorder = Color(0x47D9A83C);

  /// Gold at ~12% opacity — used as a soft background wash behind active
  /// items (e.g. the selected sidebar nav item on desktop).
  static const Color goldWash = Color(0x1FD9A83C);

  // ---------------------------------------------------------------------
  // Text — three weights of emphasis, all warm-toned (never pure white)
  // ---------------------------------------------------------------------

  /// Primary text: titles, body copy the user is meant to read directly.
  static const Color textPrimary = Color(0xFFF3ECE0);

  /// Secondary text: metadata, descriptions, subtitles — de-emphasized
  /// but still legible (e.g. "42 Titles", synopsis copy).
  static const Color textSecondary = Color(0xFFA99B87);

  /// Muted text: the least emphasized tier — field labels, hints,
  /// version strings, placeholder text.
  static const Color textMuted = Color(0xFF6E6152);

  // ---------------------------------------------------------------------
  // Semantic colors
  // ---------------------------------------------------------------------

  /// Destructive/warning actions — currently only "Sign Out". Deliberately
  /// a muted terracotta rather than a harsh red, to stay in the warm
  /// palette rather than introducing a jarring, unrelated hue.
  static const Color danger = Color(0xFFD9714F);

  /// The text color that sits *on top of* solid gold surfaces (primary
  /// buttons, checked checkboxes) — a near-black brown, not pure black,
  /// so it doesn't clash with the warm palette.
  static const Color onGold = Color(0xFF241A0C);

  // ---------------------------------------------------------------------
  // Poster gradients — since real poster art comes from TMDB at runtime, this palette exists only as a fallback for titles with no poster image available yet (e.g. still loading, or TMDB has none). Each pair is a [start, end] gradient, picked to be varied but consistent with the app's dark, moody palette rather than looking like an error state. Cycle through these deterministically by title id.
  // ---------------------------------------------------------------------
  static const List<List<Color>> posterFallbackGradients = [
    [Color(0xFF16233D), Color(0xFF0B3B46)], // deep space blue-teal
    [Color(0xFF23324A), Color(0xFF10131C)], // architectural blue
    [Color(0xFF33121C), Color(0xFF0D0509)], // neon-noir maroon
    [Color(0xFF2E3A44), Color(0xFF10151A)], // steel gray
    [Color(0xFF402A17), Color(0xFF1A1109)], // warm sepia/period
    [Color(0xFF1C1030), Color(0xFF060410)], // deep violet void
  ];

  /// Picks a fallback gradient deterministically from a title's id, so the same title always gets the same placeholder gradient instead of a random one on every rebuild.
  static List<Color> posterFallbackFor(String titleId) {
    final index = titleId.hashCode.abs() % posterFallbackGradients.length;
    return posterFallbackGradients[index];
  }
}
