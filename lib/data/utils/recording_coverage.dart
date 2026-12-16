import 'package:server_core/server_core.dart';

/// The fixed client map from a server `Coverage` value to the phrase shown
/// beside a rule or a record action (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.3
/// block D, reused by §5 and §8). Unknown coverage maps to null and the caller
/// omits the phrase -- the UI never invents coverage the server did not claim
/// (Plan §3.1 "Coverage is always surfaced", never overstated).
///
/// This is now the FALLBACK only. Every rule the server writes carries its own
/// finished sentence, and [coverageHeadline] prefers it. The map stays for the
/// places that are handed a bare coverage value and nothing else.
///
/// CORRECTED 2026-09-13. A standing rule used to be an over-the-air rule and
/// nothing else, so "antenna channels only" was true. It is not any more: a
/// rule created today is written "over the air first, then internet", which is
/// what the owner asked for in as many words -- "it should favor local Antenna
/// channels, but a series, movie or show that is actually available on IPTV
/// should be grabbed". Confirmed against this household's server by creating a
/// rule and reading it back: a phrase rule, a title rule and a team rule all
/// come back over-the-air-first, and only an older rule still held elsewhere
/// comes back over-the-air-only. A sheet that says a recording can only come
/// off the aerial when it will in fact come off the internet is the app
/// telling the household something untrue about their own recordings.
///
/// Every phrase here is plain English. Not one of them is the word the wire
/// uses.
///
/// [channelLabel] names the one channel a channel-scoped rule is tied to; when
/// the caller has no channel to name it degrades to "this channel only".
String? coveragePhrase(String? coverage, {String? channelLabel}) {
  switch (coverage) {
    case UnifiedCoverage.antennaFirst:
      return 'over the air first, then internet';
    case UnifiedCoverage.antennaOnly:
      return 'over the air only';
    case UnifiedCoverage.internetOnly:
      return 'internet channels only';
    case UnifiedCoverage.recordingAuthoritativeBroadcast:
      final label = channelLabel?.trim();
      return label == null || label.isEmpty
          ? 'this channel only'
          : '$label only';
    case UnifiedCoverage.iptvOrPlutoViewOnly:
      return 'this channel only';
    case UnifiedCoverage.alreadyInLibrary:
      return 'already in your library';
    case UnifiedCoverage.requestOnlyUntilCentralServer:
      return 'requested, not here yet';
    default:
      return null;
  }
}

/// The same fact as a line that stands on its own, under a button or beside a
/// rule.
///
/// [serverLabel] is the sentence the server already wrote for this rule and
/// wins whenever there is one, because the server knows what it actually
/// stored and this client only knows what it asked for. The map is the
/// fallback, capitalised to stand alone.
String? coverageHeadline(
  String? coverage, {
  String? serverLabel,
  String? channelLabel,
}) {
  final fromServer = serverLabel?.trim();
  if (fromServer != null && fromServer.isNotEmpty) return fromServer;
  final phrase = coveragePhrase(coverage, channelLabel: channelLabel);
  if (phrase == null || phrase.isEmpty) return null;
  return phrase[0].toUpperCase() + phrase.substring(1);
}

/// What a standing rule created today reaches, said plainly. Every route that
/// offers to start one shows this, so no two of them can describe the same
/// rule differently.
String get watchForDefaultCoverage =>
    coverageHeadline(UnifiedCoverage.antennaFirst)!;

/// Plain-language status for a Recording Manager row. The server's own
/// `Status` string wins when present; coverage is appended so a rule that can
/// only see the antenna says so in the list, not just on a detail page.
String describeRuleStatus(UnifiedRuleOrRequest rule) {
  final parts = <String>[];
  final status = rule.status.trim();
  // A REQUEST SAYS ONE THING. the owner's photo of 2026-10-17: "Daydream -- Here
  // now. · Requested, not here yet". The plugin's sentence for a request is
  // the honest one (it knows whether the title is here, on its way, paused
  // and why), and the coverage phrase beside it was a second, fixed claim
  // about every request, so a request that had arrived was also said not to
  // be here. A request now shows the server's sentence alone; the client's
  // own phrase is the fallback only when the server sent no sentence.
  if (rule.isSeerr) {
    if (status.isNotEmpty) return status;
    return coverageHeadline(rule.coverage, serverLabel: rule.coverageLabel) ??
        '';
  }
  if (status.isNotEmpty) parts.add(status);
  // The server's own sentence for this rule when it wrote one. Before this,
  // every rule written by the newer recorder fell through the map and the
  // Recording Manager showed no reach for it at all.
  final coverage = coverageHeadline(
    rule.coverage,
    serverLabel: rule.coverageLabel,
  );
  if (coverage != null) parts.add(coverage);
  if (rule.isTvHeadend && rule.fulltext == true) {
    parts.add('any mention');
  }
  // Whether the rule takes first showings only, or repeats too. It belongs on
  // the row and not only behind a Select, because it is a reach: a rule set to
  // new showings only is quietly turning airings down, and a rule that turns
  // things down while the list says nothing about it is indistinguishable from
  // a rule that is broken. the owner asked for exactly this on 2026-09-13, of a rule
  // the manager was showing no such thing for at all.
  //
  // The server's own wording, verbatim. It is the one that knows whether the
  // answer is "New showings only", "New showings and repeats", or the third
  // thing an older rule can be, "Repeats only".
  final newShowings = newShowingsPhrase(rule);
  if (newShowings != null) parts.add(newShowings);
  return parts.join(' · ');
}

/// The server's finished sentence for whether a rule takes new showings only.
///
/// Null when the server said nothing, and then nothing is shown -- the same
/// discipline coverage follows. Silence is honest; a client-invented default
/// would be the app telling the household what the recorder is doing on the
/// strength of a field that never arrived.
String? newShowingsPhrase(UnifiedRuleOrRequest rule) {
  final label = rule.recordNewOnlyLabel?.trim();
  if (label == null || label.isEmpty) return null;
  return label;
}

/// Where the new-showings answer came from, and that it cannot be moved from
/// here, as one sentence.
///
/// Said only where the setting really cannot be changed, which is where a
/// viewer would otherwise hunt for a control that is not there. The server's
/// own phrase for the origin is quoted inside it rather than re-worded, so the
/// manager and the recorder agree word for word.
///
/// "Rule" is the recorder's word, not the household's (standing rule 13), so
/// the server's "set on this rule" (the origin being the thing itself) is said
/// the same way as no origin at all: how it was set up.
String newShowingsSetByNote(UnifiedRuleOrRequest rule) {
  final setBy = rule.recordNewOnlySetBy?.trim();
  if (setBy == null ||
      setBy.isEmpty ||
      setBy.toLowerCase() == 'set on this rule') {
    // TODO(l10n)
    return 'This is how it was set up, and it cannot be changed here.';
  }
  // TODO(l10n)
  return 'This is $setBy, and it cannot be changed here.';
}
