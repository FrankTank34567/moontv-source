import 'package:flutter/widgets.dart';

/// ONE REQUEST SHEET AT A TIME, from the press that asks for one until the
/// sheet it opened has closed.
///
/// the owner, 2026-11-28 (iPhone, Search): *"On the phone this happens and pops up
/// these request messages twice."* The request sheet asks the server what it
/// may offer first (the title's sizes from the main library, the Fitness
/// opinion, the room here: GET Request/Options, often a second or more), and
/// the "Request it" row gives no sign of that wait, so a second tap went
/// through and opened a second, identical sheet under the first. Cancel then
/// closed one and left the other. The guide's hold menu had the same fault
/// and the same cure (ProgramMenuGate, 2026-10-04).
///
/// Every door to a request sheet goes through [run]: the request sheet
/// (search, Discover, Home's lists, a search airing), the series page's
/// "Finish the series" and "Better quality", the film page's "Better
/// quality", and the detail page's Seerr request. A second press while one is
/// on its way or open does nothing, and the one sheet arrives.
///
/// The gate belongs to the screen that opened the sheet: once that screen is
/// gone ([BuildContext.mounted] false), the gate is open again, so a sheet
/// whose screen was torn down mid-wait can never hold every later request.
/// test/ui/widgets/request_sheet_gate_test.dart.
abstract final class RequestSheetGate {
  static BuildContext? _holder;

  /// Whether a request sheet is being fetched for or is open.
  static bool get isBusy => _holder?.mounted ?? false;

  /// Runs [open] unless a request sheet is already on its way or open, in
  /// which case it resolves null at once and [open] is never called.
  /// [context] is the screen the press came from.
  static Future<T?> run<T>(
    BuildContext context,
    Future<T?> Function() open,
  ) async {
    if (isBusy) return null;
    _holder = context;
    try {
      return await open();
    } finally {
      if (identical(_holder, context)) _holder = null;
    }
  }

  @visibleForTesting
  static void debugReset() => _holder = null;
}
