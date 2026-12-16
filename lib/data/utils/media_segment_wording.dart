import '../calm/calm_availability.dart';
import '../models/media_segment.dart';
import '../../preference/preference_constants.dart';
import '../../l10n/app_localizations.dart';

/// Every word about skipping that a viewer can ever read, in one place.
///
/// This app is watched by the households of non technical people.
/// Standing rule 13: never put internal architecture in a UI string. The
/// server calls these things media segments and types them Intro, Outro,
/// Recap, Preview and Commercial; none of those words appear on screen here,
/// and neither do "segment", "break detection", "EDL" or the server's name.
/// The register is the one the owner set: "Skip the commercials", "Skip the
/// intro". It said "adverts" until 2026-09-26, when the owner chose American English
/// for the whole app: commercials, program, antenna.
///
/// It also means the prompt, the settings row and the acknowledgement after an
/// automatic skip cannot drift apart, because all three read from this file.
///
/// Not localised on purpose, matching the rest of the tvOS playback host
/// (the transport status line, the Keep and Delete results): the shipped
/// wording for this fork is English and is written for this audience, not
/// translated from the upstream strings, which say "Prompt User", "Do
/// Nothing" and "Commercial Segments".

/// What the skip card offers to do, as a button reads it.
String skipPromptLabel(MediaSegmentType type) => switch (type) {
  MediaSegmentType.commercial => 'Skip the commercials',
  MediaSegmentType.intro => 'Skip the intro',
  MediaSegmentType.recap => 'Skip the recap',
  MediaSegmentType.preview => 'Skip the preview',
  MediaSegmentType.outro => 'Skip the credits',
  // The parser's fallback for a kind this build has never heard of. It is
  // never configurable, so it never reaches a prompt, but a label that says
  // something plain is cheaper than one that says "Unknown".
  MediaSegmentType.unknown => 'Skip ahead',
};

/// What the player says after it skipped without being asked.
///
/// An automatic skip moves the picture on its own. A viewer who did not
/// expect that reads the jump as the television going wrong, so the player
/// has to own it in words afterwards.
String autoSkipMessage(MediaSegmentType type) => switch (type) {
  MediaSegmentType.commercial => 'The commercials were skipped.',
  MediaSegmentType.intro => 'The opening titles were skipped.',
  MediaSegmentType.recap => 'The recap was skipped.',
  MediaSegmentType.preview => 'The preview was skipped.',
  MediaSegmentType.outro => 'The credits were skipped.',
  MediaSegmentType.unknown => 'A part of this was skipped.',
};

/// The settings row title. The same phrase the card uses, so the setting and
/// the thing it controls are recognisably one subject.
String skipSettingTitle(MediaSegmentType type) => switch (type) {
  MediaSegmentType.outro => 'Skip the closing credits',
  _ => skipPromptLabel(type),
};

/// The line under CALM!'s own row on the first settings level.
String calmSettingsRowSubtitle() =>
    'Something calm instead of the commercials';

/// One plain sentence under the row saying when it applies.
String skipSettingDescription(MediaSegmentType type) => switch (type) {
  MediaSegmentType.commercial =>
    'What happens when a commercial break starts in a recording.',
  MediaSegmentType.intro =>
    'What happens when a program plays its opening titles.',
  MediaSegmentType.recap =>
    'What happens when a program replays what happened last time.',
  MediaSegmentType.preview =>
    'What happens when a program shows what is coming next time.',
  MediaSegmentType.outro =>
    'What happens when the credits roll at the end.',
  MediaSegmentType.unknown => '',
};

/// The three choices, in the owner's words.
String skipActionLabel(MediaSegmentAction action) => switch (action) {
  MediaSegmentAction.nothing => 'Off',
  MediaSegmentAction.askToSkip => 'Ask me',
  MediaSegmentAction.skip => 'Skip automatically',
};

// ---------------------------------------------------------------------------
// Calm: the second control in the Skipping section
// ---------------------------------------------------------------------------
//
// It lives in this file rather than one of its own because it is read in the
// same breath as the adverts row and the two must not drift apart. The same
// register, the same rules, the same one place to change a word.

/// The row that puts Calm on instead of the adverts.
///
/// "Calm" is the owner's own word for the ambient vistas and is the one piece of
/// this a viewer is allowed to meet, because he named the feature with it
/// and the household already calls it that. Nothing else gets through.
///
/// the owner on the wording, 2026-09-15: the viewer must never learn that adverts
/// are detected. So the row says what is seen to happen, which is that
/// something calm is on instead of the adverts. How the app knew where the
/// break was is not the viewer's business and never appears.
String calmReplacementTitle() => 'Play CALM! instead of commercials';

/// One plain sentence under the row saying when it applies.
String calmReplacementDescription() =>
    'What is on during the commercial breaks in a recording.';

/// The three choices.
///
/// the owner's own words for them are "automatically / yes / no". These are the
/// same three, named by the one thing that actually differs between the two
/// yeses: whether the viewer is given a way past. A viewer choosing between
/// two options both labelled yes cannot tell them apart, and this audience
/// gets one read of a label and no second chance.
String calmReplacementLabel(CalmAdvertReplacement value) => switch (value) {
  CalmAdvertReplacement.off => 'No',
  CalmAdvertReplacement.withSkipOffer => 'Yes, and offer to skip',
  CalmAdvertReplacement.always => 'Yes, always',
};

/// The sentence under each choice in the picker.
///
/// This is where the override has to be legible: somebody choosing "Yes,
/// always" is switching the row above this one off, and has to be told that
/// while they are choosing rather than discovering it later.
String calmReplacementOptionDescription(CalmAdvertReplacement value) =>
    switch (value) {
      CalmAdvertReplacement.off => 'The commercials play as they were recorded.',
      CalmAdvertReplacement.withSkipOffer =>
        'Something calm is on instead of the commercials, and you can still '
            'move straight on whenever you want to.',
      CalmAdvertReplacement.always =>
        'Something calm is on instead of the commercials, with nothing to '
            'press. This also turns off skipping the commercials.',
    };

/// What the adverts row says once Calm has taken it over.
///
/// The row stops being a control at that point, because none of its three
/// answers would happen. It stays on screen, saying this, rather than
/// disappearing: a setting that vanishes teaches nobody anything, and the
/// household needs to see where its skipping went.
String calmOverridesSkippingNote() =>
    'CALM! is on instead, so there is nothing to skip.';

/// Why the Calm row cannot be used, in one honest line.
///
/// Two states and two sentences, because "not yet" and "not now" are not the
/// same news. A household that has been told the vistas are still arriving
/// should read the first; one whose television cannot get an answer should
/// read the second and try again later. The other two states are usable and
/// have nothing to say.
String calmUnavailableReason(CalmAvailability availability) =>
    switch (availability) {
      CalmAvailability.empty => 'There is nothing in CALM! to play yet.',
      CalmAvailability.unavailable => 'CALM! is not available right now.',
      CalmAvailability.unknown || CalmAvailability.ready => '',
    };

/// Extra words the settings search should match for the Calm row.
List<String> calmSearchKeywords() => const [
  'calm',
  'adverts',
  'advert',
  'ads',
  'commercials',
  'breaks',
  'scenery',
  'replace',
  'instead',
  'vista',
];

/// Extra words the settings search should match, so a viewer who calls them
/// adverts, ads or titles still finds the row that says commercials.
List<String> skipSearchKeywords(MediaSegmentType type) => switch (type) {
  MediaSegmentType.commercial => const [
    'adverts',
    'advert',
    'ads',
    'commercials',
    'advertising',
    'breaks',
  ],
  MediaSegmentType.intro => const ['intro', 'opening', 'titles', 'theme tune'],
  MediaSegmentType.recap => const ['recap', 'previously on', 'catch up'],
  MediaSegmentType.preview => const ['preview', 'next time', 'coming up'],
  MediaSegmentType.outro => const ['credits', 'end credits', 'closing'],
  MediaSegmentType.unknown => const [],
};

/// The one control offered over a Calm clip, and only when the setting says
/// to offer one.
///
/// It names where it goes, not what it leaves. "Skip the adverts" would be a
/// plain lie, because there are no adverts on the screen to skip; "Skip the
/// Calm" makes the viewer responsible for a word the app chose for its own
/// convenience. What the button does, as the person in the chair
/// experiences it, is put their programme back on, so that is what it says.
///
/// Standing rule 13 holds here as everywhere in this file: nothing about
/// segments, breaks, detection, clips or libraries reaches the screen.
///
/// Only a recording's break draws it: it goes past the commercials ("Yes, and
/// offer to skip"). A break over live television draws no control at all
/// (the owner, 2026-11-23: "Drop the control (only for live calm)"); Back is the
/// only way out there. It never says "Back", which is the button, and which
/// on the panel over the picture ("Back to the program") closes a menu.
String calmResumeLabel() => 'Go to the program';

/// THE ONE PHRASE FOR LEAVING A BREAK (the owner, 2026-11-22, on the design drift
/// review M5): leaving a CALM! break means the commercials come back, and
/// every place a viewer is told how to do that says "watch the commercials"
/// (the card: "Press Back to watch them", the owner's own words). No control says
/// it: since 2026-11-23 the only control is a recording's, which goes past
/// the commercials, the other act.
const String kCalmLeaveBreakPhrase = 'Watch the commercials';

/// THE SPELLING RULE (the owner, 2026-11-22): "CALM!" is the feature's name,
/// always in capitals with the mark; "calm" in lower case is the feeling
/// ("Something calm is on instead of the commercials"). Never "Calm" or
/// "Be Calm!" on a screen. Pinned by test/l10n/calm_words_test.dart.
const String kCalmName = 'CALM!';

/// The mark in the corner of a Calm vista, and the whole of what that
/// corner says.
///
/// the owner's own branding, 2026-09-19, and it is exact: the exclamation mark is
/// part of it, and it matches the channel he named CALM! TV. This is the one
/// piece of the feature that says its own name on the playback screen, which
/// this file already allows for the settings rows: "Calm" is the owner's word and
/// the household already uses it.
///
/// It is BRANDING, NOT AN INSTRUCTION. Nothing about it is a control, it
/// never takes the focus ring, and it says nothing a viewer is meant to act
/// on. Standing rule 13 is untouched: it names the feature, not the
/// machinery, and no viewer learns from it that an advert break was found.
String calmBrandMark() => 'Be CALM!';

/// The line under the mark, saying plainly what is happening.
///
/// ADDED 2026-09-19 at the owner's request, on seeing the overlay on a television:
/// *"The Be Calm! message needs a subtitle that says, your commercial is
/// being replaced"*.
///
/// NOTE THAT THIS RELAXES THE CAREFUL SILENCE ABOVE, DELIBERATELY AND ON HIS
/// INSTRUCTION. The paragraph on [calmBrandMark] argues that the mark names
/// the feature and never lets on that an advert break was detected. This
/// sentence does let on, and that is the point: the households of viewers
/// who are not technical are about to see their programme replaced by a
/// waterfall, and a household that does not know why assumes the box is
/// broken and reaches for the phone. Standing rule 13 says the viewer never
/// meets the MACHINERY, not that the viewer is kept in the dark about what
/// their own television is doing. "Your commercial is being replaced" names
/// the outcome in the household's own words. It says nothing about comskip,
/// segments, offsets or vistas.
///
/// Second person and present tense on purpose: it is happening now, to them.
/// Not a control, never focusable, nothing to act on.
String calmBrandSubtitle() => 'Your commercial is being replaced';

/// How much longer the vista is on, as a sentence rather than a clock.
///
/// WHAT THIS COUNTS TO, AND WHY IT IS A CEILING. The one thing about a Calm
/// interlude that is genuinely known in advance is when the break's own
/// timer will fire, and that timer is the LATEST the programme can come
/// back: the other four return paths (the vista ending, the vista erroring,
/// the no-first-frame grace, and the viewer pressing something) are all
/// strictly earlier. So this number is a promise of "no longer than this"
/// and never of "exactly this", and it is rounded UP for the same reason.
/// Told two minutes and given the programme at ninety seconds, a household
/// has had a small gift; told ninety seconds and still sitting there at two
/// minutes, they have been lied to. Only one of those is survivable.
///
/// WHERE IT IS ACTUALLY READ, SINCE 2026-09-19. the owner asked for a ring around
/// the play glyph that empties as the break runs down, in place of anything
/// numeric, and he is right: a digit changing once a second is a metronome,
/// it pulls the eye off the vista and turns waiting into counting. So this
/// sentence is not painted on the screen. It is what a SCREEN READER says
/// for the ring, because an emptying arc tells somebody who cannot see it
/// nothing at all, and the household this was built for was chosen for poor
/// eyesight. Putting it back on the screen is one widget if he changes his
/// mind.
///
/// WHY IT IS NOT "1:42" EVEN SPOKEN. It is more precision than the
/// machinery honestly has, for the reason above. So the phrase steps down a
/// minute at a time, then twice more, and it changes five or six times
/// across a whole advert break instead of two hundred. A viewer who wants
/// to know whether there is time to make tea is answered exactly as well.
///
/// THE BANDS ARE EXACTLY A MINUTE WIDE above one minute, so the phrase
/// changes on a steady rhythm rather than lurching. Below that there are two
/// rungs and then the overlay is gone. Under twenty seconds no number is
/// worth reading, so it says so.
String calmReturnCountdown(Duration remaining) {
  final seconds = remaining.isNegative ? 0 : remaining.inSeconds;
  if (seconds <= kCalmCountdownMoment) {
    return 'Your program is back in a moment.';
  }
  if (seconds <= 60) {
    return 'Your program is back in about a minute.';
  }
  // Rounded up, so the figure is never optimistic. 61s and 120s both read
  // two minutes; 121s reads three.
  final minutes = (seconds + 59) ~/ 60;
  return 'Your program is back in about $minutes minutes.';
}

/// Below this there is no number worth putting on a screen.
///
/// The shortest break this feature will ever fill is ten seconds
/// (kCalmMinimumBreak), so such a break spends its whole life saying "in a
/// moment", which is the truth about it.
const int kCalmCountdownMoment = 20;

/// The switch under the Calm row that carries it over to live television
/// (TODO #67). Shown only while that row says yes.
///
/// Rule 13 holds here too: the sentence says what the viewer will see and
/// when, never how the app knows where a break is. "The first break plays
/// for a minute or two" and "go back to live at any time" are things the
/// viewer can see and do; nothing about how the breaks are found is. The
/// words are the design's (CALM-OVER-LIVE-DESIGN-2026-11-21 section 6).
String calmLiveTvTitle() => 'CALM! on live TV too';

String calmLiveTvDescription() =>
    'On any live channel, CALM! replaces the commercials. The first '
    'break on a channel plays for a minute or two before CALM! can take '
    'over. You can go back to live at any time.';

/// The second switch: once a break has been covered, stay behind live so
/// every later break is covered from its start. Renamed from "Start three
/// minutes behind live" (the owner 2026-11-21: plain words, and off means the app
/// returns to live after each break), then made to say what the code does
/// (settings audit 2026-11-21): the distance is always 3 minutes
/// (kLiveBufferBehind), and after Live the next break is handled as a first
/// break, so the viewer falls 3 minutes behind again inside Calm, unnoticed
/// (.spec/CALM-OVER-EVERY-LIVE-CHANNEL-2026-11-21.md, "After Live"). The
/// words are in the ARB (calmLiveStartBehindTitle, ...Description).
String calmLiveStartBehindTitle(AppLocalizations l10n) =>
    l10n.calmLiveStartBehindTitle;

String calmLiveStartBehindDescription(AppLocalizations l10n) =>
    l10n.calmLiveStartBehindDescription;

