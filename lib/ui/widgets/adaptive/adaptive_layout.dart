import 'package:flutter/widgets.dart';

import '../../../platform/size_class_channel.dart';
import '../../../util/platform_detection.dart';

export '../../../platform/size_class_channel.dart' show SizeClass;

/// How much room a screen has, decided the way Apple decides it.
///
/// `.spec/the design notes` section 4.1. Layout follows
/// the space available, never the device: a narrow iPad window gets the phone
/// layout, a phone in landscape stays a phone. Layout code reads
/// `AdaptiveLayout.of(context).widthClass`, never `PlatformDetection`.
///
/// **Where the numbers come from.**
///  * On iPhone and iPad, the window scene's own size classes, reported by the
///    Runner over `moonfin/size_class` ([SizeClassChannel]).
///  * Anywhere else, on iOS before the first report, and for the frame where
///    the report still describes the window's previous size: a logical width under
///    [compactWidthBreakpoint] is compact, otherwise regular (option B, the
///    same 600 the app always used, applied to the width the screen really
///    has rather than to the device's shortest side).
///
/// **Never on a television.** `lib/app.dart` builds [AdaptiveLayoutScope] only
/// off TV, so on the Apple TV [maybeOf] is always null and every shared widget
/// that asks keeps its TV path. That is the guarantee the spec's section 7
/// gives: nothing changes on the Apple TV.
///
/// `PlatformDetection.useMobileUi` stays, but only for questions that really
/// are about the device: which settings profile the phone syncs under, the
/// touch idiom (hover previews, volume swipes), CarPlay. A question about
/// arrangement (one column or two, list or grid, which navigation bar) asks
/// this instead.
@immutable
class AdaptiveLayoutData {
  const AdaptiveLayoutData({
    required this.widthClass,
    required this.heightClass,
    required this.size,
    required this.textScale,
    this.fromSystem = false,
    this.isPad = false,
  });

  /// Logical width under this is compact when nothing better is known.
  static const double compactWidthBreakpoint = 600;

  /// Logical height under this is compact when nothing better is known (an
  /// iPhone held sideways is about 400 tall).
  static const double compactHeightBreakpoint = 500;

  /// The text scale from which rows stack (section 3, rule 2).
  ///
  /// iOS Larger Text: the largest standard size, xxxLarge, is body 23 pt over
  /// the default 17 (1.35); the first accessibility size, AX1, is 28 pt
  /// (1.65), and AX5 is 53 pt (3.1). 1.5 sits between them, so every
  /// accessibility size stacks and no standard size does.
  static const double accessibilityTextScale = 1.5;

  final SizeClass widthClass;
  final SizeClass heightClass;

  /// The logical size the decision was made for.
  final Size size;

  /// The text scale everything below draws at (the system's, times the app's
  /// own UI size), as the scaler reports it for body text.
  final double textScale;

  /// True when the size classes are the window scene's own, false when they
  /// were worked out from the width.
  final bool fromSystem;

  /// The device is an iPad. Only for device questions (an iPad ignores
  /// orientation requests); a layout decision must not read it.
  final bool isPad;

  bool get isCompactWidth => widthClass == SizeClass.compact;
  bool get isRegularWidth => widthClass == SizeClass.regular;
  bool get isCompactHeight => heightClass == SizeClass.compact;

  /// Regular in both directions: an iPad-sized window, whatever the device.
  /// An iPad full screen, and the inner display of an iPhone Duo (Apple,
  /// "Prepare your app for iPhone Duo", tech talk 111461: "On the inner
  /// display ... it has regular horizontal and vertical size classes"). Not
  /// an iPhone held sideways, which is compact height.
  bool get isRegularInBoth => isRegularWidth && !isCompactHeight;

  /// The viewer runs Larger Text at an accessibility size: rows become stacks
  /// and titles wrap.
  bool get usesAccessibilityText => textScale >= accessibilityTextScale;

  /// Works the classes out for [size], preferring the scene's [system] report.
  factory AdaptiveLayoutData.resolve({
    required Size size,
    required double textScale,
    SceneSizeClasses? system,
  }) {
    // A report about the window before this one (it and Flutter's new size
    // arrive separately) is not used for this frame: the width decides until
    // the scene's report for this size comes in, usually the next frame.
    // Without this, an iPhone Duo closed mid-use drew one frame of the inner
    // display's iPad layout squeezed into the outer display (2026-11-21).
    if (system != null && system.describes(size)) {
      return AdaptiveLayoutData(
        widthClass: system.horizontal,
        heightClass: system.vertical,
        size: size,
        textScale: textScale,
        fromSystem: true,
        isPad: system.isPad,
      );
    }
    return AdaptiveLayoutData(
      widthClass: size.width < compactWidthBreakpoint
          ? SizeClass.compact
          : SizeClass.regular,
      heightClass: size.height < compactHeightBreakpoint
          ? SizeClass.compact
          : SizeClass.regular,
      size: size,
      textScale: textScale,
      // Without the scene's word the device is guessed the old way: an iOS
      // screen whose shortest side is tablet-sized. A stale report still
      // knows the device.
      isPad: system?.isPad ??
          (PlatformDetection.isIOS && size.shortestSide >= 600),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AdaptiveLayoutData &&
      other.widthClass == widthClass &&
      other.heightClass == heightClass &&
      other.size == size &&
      other.textScale == textScale &&
      other.fromSystem == fromSystem &&
      other.isPad == isPad;

  @override
  int get hashCode =>
      Object.hash(widthClass, heightClass, size, textScale, fromSystem, isPad);

  @override
  String toString() =>
      'AdaptiveLayoutData(${widthClass.name} x ${heightClass.name}, '
      '${size.width.toStringAsFixed(0)}x${size.height.toStringAsFixed(0)}, '
      'text ${textScale.toStringAsFixed(2)}'
      '${fromSystem ? ', system' : ''}${isPad ? ', iPad' : ''})';
}

/// Puts the [AdaptiveLayoutData] for the space below it into the tree.
///
/// One at the root (`lib/app.dart`, off TV only), under the app's text scale
/// so [AdaptiveLayoutData.textScale] is the scale text is really drawn at. It
/// rebuilds from the same state on every resize: nothing below it is torn
/// down when the class changes, so a resized iPad window keeps its scroll
/// position and its playing video (section 4.4).
class AdaptiveLayoutScope extends StatefulWidget {
  const AdaptiveLayoutScope({super.key, required this.child});

  final Widget child;

  @override
  State<AdaptiveLayoutScope> createState() => _AdaptiveLayoutScopeState();
}

class _AdaptiveLayoutScopeState extends State<AdaptiveLayoutScope> {
  @override
  void initState() {
    super.initState();
    SizeClassChannel.current.addListener(_onSystemChanged);
  }

  @override
  void dispose() {
    SizeClassChannel.current.removeListener(_onSystemChanged);
    super.dispose();
  }

  void _onSystemChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final data = AdaptiveLayoutData.resolve(
      size: MediaQuery.sizeOf(context),
      textScale: MediaQuery.textScalerOf(context).scale(17) / 17,
      system: SizeClassChannel.current.value,
    );
    return AdaptiveLayout(data: data, child: widget.child);
  }
}

/// The inherited half of [AdaptiveLayoutScope].
class AdaptiveLayout extends InheritedWidget {
  const AdaptiveLayout({super.key, required this.data, required super.child});

  final AdaptiveLayoutData data;

  /// The layout data, or null where there is none: always on a television,
  /// and in a test that pumps a widget without a scope.
  static AdaptiveLayoutData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AdaptiveLayout>()?.data;

  /// The layout data. Asserts that a scope is above [context].
  static AdaptiveLayoutData of(BuildContext context) {
    final data = maybeOf(context);
    assert(data != null, 'No AdaptiveLayoutScope above this context');
    return data!;
  }

  /// The layout data where it decides arrangement: iPhone and iPad.
  ///
  /// Null everywhere else, and the caller keeps the rule it had. Android
  /// phones, desktops and web are not part of the iPhone/iPad work and keep
  /// their old answers until someone looks at them on their own hardware.
  static AdaptiveLayoutData? governing(BuildContext context) =>
      PlatformDetection.isIOS ? maybeOf(context) : null;

  /// Compact width, for code that has to answer without a scope too.
  ///
  /// With a scope: the scope's answer. Without one, never compact on a
  /// television, and otherwise the width rule.
  static bool isCompactWidth(BuildContext context) {
    final data = maybeOf(context);
    if (data != null) return data.isCompactWidth;
    if (PlatformDetection.isTV) return false;
    return MediaQuery.sizeOf(context).width <
        AdaptiveLayoutData.compactWidthBreakpoint;
  }

  /// Phone-sized arrangement: on iPhone and iPad the window's width class
  /// (an iPad window in regular width is not a phone), everywhere else the
  /// old device answer, [PlatformDetection.useMobileUi]. For the reads of
  /// `useMobileUi` that decide a size or an arrangement rather than a device
  /// question (round 11 review, .spec/IOS-IPADOS-PLAN-2026-09-25.md
  /// section 12).
  static bool phoneSized(BuildContext context) =>
      governing(context)?.isCompactWidth ?? PlatformDetection.useMobileUi;

  /// How much smaller the small cards (posters and stills in rows and grids)
  /// are drawn on iPhone and iPad than the television-sized defaults (the owner,
  /// 2026-10-05: "iOS small cards smaller"): 0.85 in compact width (an
  /// iPhone 17 fits four posters across, not three and a half; 0.78 left a
  /// 78 pt poster too narrow for a readable title), 0.9 in regular width. 1.0 everywhere else, so the television, desktop and
  /// Android are untouched.
  static double cardScale(BuildContext context) {
    final data = governing(context);
    if (data == null) return 1.0;
    return data.isCompactWidth ? compactCardScale : regularCardScale;
  }

  static const double compactCardScale = 0.85;
  static const double regularCardScale = 0.9;

  /// True only off TV, in a scope, at an accessibility text size: the
  /// condition every stacked row in the app tests.
  static bool stacksForAccessibilityText(BuildContext context) =>
      maybeOf(context)?.usesAccessibilityText ?? false;

  /// Whether the root of the app builds a scope at all. Off TV only: the
  /// spec's section 7 rule, `!PlatformDetection.isAppleTV`, widened to every
  /// 10-foot build, which has no use for a phone's size classes either.
  static bool get enabledForThisBuild => !PlatformDetection.isTV;

  @override
  bool updateShouldNotify(AdaptiveLayout oldWidget) => data != oldWidget.data;
}
