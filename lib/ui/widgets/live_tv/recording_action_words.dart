/// The words the record button uses, in the one place that owns them.
///
/// There are two contextual sheets in this app and they are not going to
/// become one: the record sheet rises inside the live player over video that
/// keeps playing, and the program action list is a route-level sheet the guide
/// and search both open. What they must never do is word the same action
/// differently, so both read their labels from here.
///
/// the owner's rule for all of it, 2026-09-13: *"one destination, three doors, and
/// the first press is always the obvious thing. Down is the depth gesture
/// everywhere."* Every sheet therefore ends at [moreOptions], which is the
/// only way into the one options screen, and every sheet leads with the one
/// action the viewer most likely came for.
///
/// Plain English throughout (STANDING-RULES 13): no rule, timer, autorec,
/// series timer, EDL, or the name of any component doing the work.
///
/// The words are the ARB's since round 13 (2026-11-19), read in the app's
/// language through [currentAppLocalizations]: the sheets are built without
/// a context. They are getters, so a sheet row that names one is no longer
/// const.
library;

import '../../../l10n/current_app_localizations.dart';

/// Row 1 on a programme nobody is recording. The obvious thing, and the thing
/// the cursor lands on.
String get recordThisShowingLabel =>
    currentAppLocalizations().recordActionRecordThisShowing;

/// The same row when the programme is a sporting event. "This showing" is a
/// broadcast; "this game" is what the viewer came for, and saying it is the
/// difference between knowing you got the game and hoping you did.
String get recordThisGameLabel =>
    currentAppLocalizations().recordActionRecordThisGame;

/// Row 1 on a programme that is recording right now.
String get stopRecordingLabel =>
    currentAppLocalizations().recordingOptionsStopRecording;

/// The escape hatch under it: closes the sheet, records nothing, changes
/// nothing.
///
/// the owner's word here was "Keep this one". Changed to name the state rather than
/// the object, because on a programme that is recording *now*, "keep this one"
/// reads as "do not delete this recording" -- a different promise about a
/// different thing. What the row really does is leave the recording running,
/// so that is what it says. It exists because the row above it is destructive
/// and holds focus: a viewer who pressed Record by accident needs a row that
/// plainly means "sorry, carry on" (TIVO 7 rule 4, mistakes stay cheap).
///
/// "Keep recording" since 2026-09-26 (was "Leave it recording"): every answer
/// in the app that changes nothing is "Keep ..." in sentence case, and this is
/// word for word the safe answer to the options screen's own "Stop recording"
/// question, so the two doors to one action say the same thing.
String get leaveItRecordingLabel => currentAppLocalizations().keepRecording;

/// Extends the current showing's end so a programme that runs long is not cut
/// off.
///
/// the owner's word was "Record to the end anyway". Changed because "anyway" asks
/// the viewer to work out what it is in spite of; this names the thing that
/// actually happens to the recording. Backed by a real write measured on
/// 2026-09-13 -- see `LiveTvRecordRepository.keepRecordingIfItRunsLong`.
String get keepRecordingIfLongLabel =>
    currentAppLocalizations().recordActionKeepRecordingIfLong;

/// The standing rule, said the way the owner says it.
///
/// Replaces `Watch For "X" anywhere`. Two changes: "anywhere" was about place,
/// and place is already the coverage line's job, so it read as a second and
/// quieter answer to a question already answered; and the capitalised
/// `Watch For` in quotes read as the name of a feature rather than as a
/// sentence about a programme.
String watchForEveryTimeLabel(String title) =>
    currentAppLocalizations().recordActionWatchForEveryTime(title.trim());

/// The same row on a sporting event, once per team. Word for word what the
/// team tile in search says, so the two places a viewer can start the same
/// rule read the same.
///
/// [sport] is the team's sport as the drawer's team buttons say it
/// ("football", "women's basketball"), said before "game" on the record
/// sheet: "Watch for every Riverside Lions football game" (the owner 2026-11-10,
/// asked whether the record sheet should say the sport as the drawer does:
/// "Yes"). A school plays several sports and each is its own rule. Null or
/// empty: the row names the team alone, as before.
String watchForTeamLabel(String team, {String? sport}) {
  final said = sport?.trim() ?? '';
  final l10n = currentAppLocalizations();
  return said.isEmpty
      ? l10n.recordActionWatchForTeam(team)
      : l10n.recordActionWatchForTeamSport(team, said);
}

/// The series rule that follows the programme itself.
///
/// the owner's word was "Record this and the rest". Changed because "the rest"
/// leaves the viewer to work out the rest of what, and because this row sits
/// directly under one that also records more than one showing -- the two have
/// to be told apart at a glance from a sofa. "Every episode" says which set.
String get recordEveryEpisodeLabel =>
    currentAppLocalizations().contextMenuRecordEveryEpisode;

/// The last row of every contextual sheet, and the only door into the one
/// options screen.
///
/// It replaced "Manage recordings", which went to the list of everything
/// instead of to this programme's own settings. The list is still one press
/// further on, from the bottom of the options screen, so nothing was lost --
/// but the row a viewer presses after choosing a programme now lands on that
/// programme.
String get moreOptionsLabel => currentAppLocalizations().recordActionMoreOptions;

/// The half-line on the right of [moreOptionsLabel].
String get moreOptionsSubLabel =>
    currentAppLocalizations().recordActionMoreOptionsSubLabel;

/// Shown instead of a stop row when more than one rule shares a title and a
/// stop here would take down more than the viewer meant.
String get manageInRecordingManagerLabel =>
    currentAppLocalizations().recordActionManageInRecordingManager;

/// Said when Record is pressed on CALM! TV, which is never recorded (the owner,
/// 2026-10-04: "Calm TV should not be recordable from any menu"). Every menu
/// leaves its record rows out on Calm; this answers the one press that has
/// no menu to leave them out of, the remote's own Record button.
String get calmNotRecordedNotice =>
    currentAppLocalizations().recordActionCalmNotRecorded;

/// Said when Record is pressed by a profile whose server policy does not let
/// it record (Guest). The bar draws no Record or Watch For for it; this
/// answers the remote's own Record button, as [calmNotRecordedNotice] does.
String get profileCannotRecordNotice =>
    currentAppLocalizations().recordActionProfileCannotRecord;
