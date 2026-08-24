/// Spacing and corner-radius scale for Movie Vault.
///
/// Using a small fixed scale (rather than arbitrary pixel values scattered
/// through widget code) keeps paddings/margins consistent across screens
/// and makes future design tweaks a one-line change here instead of a
/// find-and-replace across the codebase.
class AppSpacing {
  AppSpacing._();

  // ---------------------------------------------------------------------
  // Spacing scale — use these for padding, margin, and SizedBox gaps.
  // Roughly doubles at each step, which covers most real layout needs
  // without offering so many options that consistency breaks down.
  // ---------------------------------------------------------------------

  /// 4px — tight gaps: between an icon and its label, checkbox and text.
  static const double xs = 4;

  /// 8px — small gaps: between a poster and its title/year caption.
  static const double sm = 8;

  /// 12px — default gap between related but distinct elements.
  static const double md = 12;

  /// 16px — the app's standard screen-edge padding (left/right margins
  /// on every screen — topbar, row sections, form fields all align to this).
  static const double lg = 16;

  /// 20px — used inside sheets/modals, which sit slightly further from
  /// their own edges than a full screen does.
  static const double xl = 20;

  /// 24px — section-level spacing: gap above a new section heading,
  /// desktop screen padding.
  static const double xxl = 24;

  /// 32px — largest standard gap, used sparingly (e.g. above the
  /// account avatar hero).
  static const double xxxl = 32;

  // ---------------------------------------------------------------------
  // Corner radius scale — the app leans toward generous, soft rounding
  // rather than sharp corners, consistent throughout every surface.
  // ---------------------------------------------------------------------

  /// 8px — smallest radius: checkboxes, small icon buttons.
  static const double radiusSm = 8;

  /// 10px — poster cards in grids/rows, input fields.
  static const double radiusMd = 10;

  /// 14px — collection cards, the large poster on Title Details.
  static const double radiusLg = 14;

  /// 20px — centered modals (Create Collection, Edit Note).
  static const double radiusXl = 20;

  /// 22px — bottom sheets' top corners (Add to Collection).
  static const double radiusSheet = 22;

  /// A very large value used to render fully-rounded "pill" shapes:
  /// genre tags, the search field, the segmented toggle.
  static const double radiusPill = 999;

  // ---------------------------------------------------------------------
  // Component-specific sizing — dimensions that show up in more than one
  // place and are worth naming rather than repeating as magic numbers.
  // ---------------------------------------------------------------------

  /// Fixed width for a poster card inside a horizontally-scrolling row
  /// (Favorites, Watchlist, Related Titles on narrow/mobile layouts).
  static const double posterRowCardWidth = 128;

  /// Standard icon-button tap target — meets the ~44px minimum
  /// recommended touch-target size on mobile.
  static const double iconButtonSize = 36;

  /// Diameter of the small avatar shown in topbars/nav.
  static const double avatarSizeSmall = 32;

  /// Diameter of the large avatar shown on Account/Manage Profile.
  static const double avatarSizeLarge = 96;

  /// Height of the floating "+" button on the Library screen.
  static const double fabSize = 52;
}
