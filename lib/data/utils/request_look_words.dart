// TODO(l10n): the look sheet's own few words, as house_space_words.dart's.
// Everything else on the sheet is the server's sentences, shown as they stand.

/// The words the look sheet says itself (2026-12-03: requests look first,
/// say it, then act). What was found, what a yes would do, how big it is,
/// what happens to recordings and until when a replaced copy can be put back
/// are the server's own sentences ([RequestLook.lines]).
abstract final class RequestLookWords {
  /// While the host has not answered the look yet.
  static const String looking =
      'Looking at what this house and the main library have.';

  /// The look could not be made, or its answer never came.
  static const String couldNotLook =
      "That couldn't be looked up. Try again later.";

  /// A go that neither started nor said why.
  static const String didNotStart = "That didn't start. Try again later.";

  /// A go the server started and wrote no sentence for.
  static const String started =
      'Started. It is in the Recording Manager, under Requested.';

  /// A go answered "stale" with no sentence of the server's.
  static const String planChanged =
      'What was shown has changed since. Look again before starting it.';

  /// A job's row whose cancel found it gone already (it had finished).
  static const String alreadyOver =
      'That had already finished. There was nothing left to cancel.';

  /// While a yes is on its way to the server.
  static const String sending = 'Sending…';

  /// Under [sending]: closing the sheet does not take the yes back.
  static const String sendingGoesOn = 'It carries on if you close this.';

  /// The button of the sending state.
  static const String close = 'Close';

  /// A yes that got no answer in time: it may have started.
  static const String noAnswerYet =
      'No answer yet. Look in the Recording Manager, under Requested, '
      'before asking again.';

  /// The plain request while the server looks first.
  static const String checking = 'Checking what the house already has…';

  /// A job's row cancelled, when the server sent no sentence of its own.
  static const String cancelled = 'Cancelled. What already arrived stays.';

  /// A job's row: the cancel was asked and the server has not answered yet.
  static const String stopping = 'Stopping…';

  /// A job's row: the cancel got no answer and no sentence.
  static const String couldNotCancel =
      "That couldn't be cancelled right now. Try again in a moment.";

  /// The plan shown is too old to act on, or is not the one the server holds.
  static const String lookAgain = 'Look again';

  /// The second question's yes.
  static const String yesStartIt = 'Yes, start it';

  /// Offered when the server said the specials are left out.
  static const String includeSpecials = 'Include the specials';

  /// The plain request's second question: its yes.
  static const String requestAnyway = 'Request it';

  /// A look-then-go job's row is sent the remove label "Cancel"; as the
  /// Recording Manager's question beside "Keep it" that would read "Cancel?"
  /// / "Cancel", so the row says what is cancelled.
  static const String cancelThis = 'Cancel this';

  static bool isJobCancel(String rowId, String serverLabel) =>
      serverLabel == 'Cancel' && rowId.startsWith('plan:');

  /// "Season 2 of 4" while a better copy is searched for, or null.
  static String? progress(int? done, int? of) =>
      done != null && of != null && of > 1 && done < of
      ? 'Checked $done of $of.'
      : null;
}
