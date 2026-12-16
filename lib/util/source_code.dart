/// Where Moon TV's complete corresponding source is published.
///
/// the owner, 2026-11-16: publish a clean source copy, relabelled GPL-3.0-or-later.
/// Every App Store build is tagged there as `store/<build number>`, so the
/// source of any build anyone holds can be found from its build number. The
/// tags are made by the source-export tool, not by the app.
///
/// THE ONE PLACE THE ADDRESS LIVES. The About screen's Source Code notice
/// (support_dialog.dart) and the AetherEngine notice (native_licenses.dart)
/// both read it from here; change it here and nowhere else.
library;

/// The public source repository.
const String kSourceCodeUrl = 'https://github.com/FrankTank34567/moontv-source';

/// The prefix of each App Store build's tag in [kSourceCodeUrl].
const String kSourceTagPrefix = 'store/';
