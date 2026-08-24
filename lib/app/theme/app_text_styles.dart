import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Typography scale for Movie Vault.

class AppTextStyles {
  AppTextStyles._();

  static const String _displayFamily = 'PlayfairDisplay';
  static const String _bodyFamily = 'Inter';

  /// Base display style — every display/heading style below starts here
  /// and layers on size/weight/color, so the font family only has to be
  /// named in one place.
  static TextStyle get _displayBase =>
      const TextStyle(fontFamily: _displayFamily);

  /// Base body/UI style — same idea, for every non-display style below.
  static TextStyle get _bodyBase => const TextStyle(fontFamily: _bodyFamily);

  // ---------------------------------------------------------------------
  // Display styles (Playfair Display) — titles and headings only
  // ---------------------------------------------------------------------

  /// A movie/show title on its Title Details screen. The largest text
  /// in the app.
  static TextStyle get detailsTitle => _displayBase.copyWith(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  /// Page-level headings: "My Collections" on Library, a collection's
  /// own name on the Collection screen.
  static TextStyle get pageHeading => _displayBase.copyWith(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
  );

  /// Section headings within a screen: "Favorites", "Synopsis",
  /// "My Notes", "Related Titles".
  static TextStyle get sectionHeading => _displayBase.copyWith(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  /// The "Movie Vault" wordmark specifically — brand moments only
  /// (Account screen hero, sidebar brand on desktop). Uses gold rather
  /// than primary text color since it functions as a small logo.
  static TextStyle get brandWordmark => _displayBase.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.goldBright,
    letterSpacing: .5,
  );

  /// The smaller "{Name}'s" line that sits above the wordmark on Account.
  static TextStyle get vaultOwnerLine => _displayBase.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  /// Large stylized text baked into a poster card (the title rendered
  /// over the gradient/poster art itself, not the caption underneath).
  static TextStyle get posterOverlayTitle => _displayBase.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: const Color(0x99FFFFFF), // white at ~60% opacity
    letterSpacing: .6,
    height: 1.25,
  );

  // ---------------------------------------------------------------------
  // Body / UI styles (Inter)
  // ---------------------------------------------------------------------

  /// Long-form body copy: synopsis text, note text.
  static TextStyle get body => _bodyBase.copyWith(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.65,
  );

  /// Primary-emphasis body text: settings-row labels, collection-card
  /// names when a lighter weight than the display face is preferred.
  static TextStyle get bodyPrimary => _bodyBase.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  /// Metadata line under a poster: title/year, or a details screen's
  /// "2014 • 2h 49m • ★8.7" line.
  static TextStyle get metadata => _bodyBase.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// Smaller captions: poster year under the poster title, collection
  /// title counts.
  static TextStyle get caption => _bodyBase.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// A poster card's own title, directly under the artwork.
  static TextStyle get posterTitle => _bodyBase.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  /// All-caps field/section labels: "DISPLAY NAME", "LAST SYNCED".
  static TextStyle get label => _bodyBase.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textMuted,
    letterSpacing: 1,
  );

  /// Text inside primary/ghost buttons.
  static TextStyle get button =>
      _bodyBase.copyWith(fontSize: 14.5, fontWeight: FontWeight.w700);

  /// Genre pill text (outlined chips on Title Details).
  static TextStyle get pill => _bodyBase.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.gold,
  );

  /// Text typed into or shown inside form fields (search bar, Create
  /// Collection name field, Manage Profile fields).
  static TextStyle get input => _bodyBase.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  /// Placeholder/hint text inside form fields.
  static TextStyle get inputHint => _bodyBase.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  /// Bottom-nav / sidebar-nav item labels.
  static TextStyle get navLabel =>
      _bodyBase.copyWith(fontSize: 11, fontWeight: FontWeight.w600);
}
