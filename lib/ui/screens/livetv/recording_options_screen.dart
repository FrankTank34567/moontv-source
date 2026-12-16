import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/recording_rule_options.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/clock_format.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/live_tv/rule_matches_model.dart';
import '../../widgets/live_tv/rule_matches_panel.dart';
import '../../widgets/focus/focus_glide.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import 'overlay/live_sound_cues.dart';
import 'recently_deleted_words.dart';
import 'widgets/live_tv_confirm_dialog.dart';
import 'widgets/live_tv_section_scaffold.dart';
import 'widgets/recording_manager_theme.dart';
import '../../../util/focus/named_focus_node.dart';

/// "Recording options" -- the *one* editor for a standing recording rule
/// (TIVO-DESIGN-PRINCIPLES.md §2). It is reachable from many doors (the show
/// page, the guide, Recordings, the Recording Manager) but there is only ever
/// this one screen, because two editors could disagree.
///
/// Shape, straight out of §2 and §5:
///  * One vertical column of large-type rows on a flat dark field, one
///    unmistakably focused. No panels, no tabs, no grid.
///  * A row that the backing system cannot express is **absent**, never greyed
///    out with no explanation -- [RecordingRuleOptions.capabilities] decides.
///  * Select cycles a row's value in place, exactly as the Season Pass options
///    screen did; Left/Right steps back and forward through the same choices.
///    Nothing here needs a second screen, so nothing costs an extra press.
///  * Changes apply as they are made and Menu/Back goes up exactly one level.
///    There is no Save button to forget to press (§1, §7 rule 4).
///  * Coverage is always on screen, in words (Plan §3.1) -- the viewer never
///    has to infer what the rule can and cannot reach.
///
/// The screen's own words are in the ARB (round 13 literal sweep,
/// 2026-11-19); the values and notes the rule model writes stay its own.
/// The action a door asked for before any rule exists, and how to carry it out.
///
/// This is what turns the one editor into door one. the owner, 2026-09-13: *"it
/// should provide default and the focus on a start recording or start looking
/// button, but pressing down, should give you more options."* So on the
/// creation path the screen opens with the action at the top holding focus and
/// the defaults already filled in underneath as current values -- one Select
/// records, and Down walks into the options without the viewer ever meeting a
/// blank form.
///
/// Absent on the editing path, where the rule already exists, every change
/// applies as it is made and there is nothing to commit.
@immutable
class RecordingOptionsCommit {
  /// The words on the action row: "Record this showing", "Watch for this
  /// every time", "Record every episode".
  final String label;

  /// The quiet half-line on the right of the row: when it airs, what the rule
  /// would reach. Never a second copy of the label.
  final String? subLabel;

  /// Carries the action out with whatever the viewer chose above it. False
  /// means nothing was created and the screen stays put, because a screen that
  /// closes on a failure has told the viewer it worked.
  final Future<bool> Function(RecordingRuleOptions chosen) onCommit;

  const RecordingOptionsCommit({
    required this.label,
    required this.onCommit,
    this.subLabel,
  });
}

class RecordingOptionsScreen extends StatefulWidget {
  /// The rule's title, as the viewer knows it (the show name, or the phrase a
  /// fulltext rule watches for).
  final String title;

  /// A team rule's league and sport ("NFL Football", "NCAA Football"), shown
  /// beside [title]. Null for everything that is not a team.
  final String? league;

  /// The rule as it stands. The screen edits a local copy and reports every
  /// change through [onChanged]; it never mutates this instance.
  final RecordingRuleOptions options;

  /// Fired on every edit, with the whole new value. The caller owns
  /// persistence -- this screen has no repository of its own.
  final ValueChanged<RecordingRuleOptions>? onChanged;

  /// The destructive final row. When null the row is still shown but simply
  /// pops the screen after confirming, so it is never a dead control.
  final VoidCallback? onStopRecording;

  /// Runs the search behind the "What this matches" panel.
  ///
  /// When null the screen wires its own, from
  /// [UnifiedSearchRepository.matchesFor], so every door into this one editor
  /// gets the preview without each caller having to remember to pass it. That
  /// self-wiring is deliberately limited to **phrase rules** -- see
  /// [_effectiveSearch] for why a Jellyfin series timer must not get one.
  ///
  /// A null result (no Unified Search plugin, or the call failed) simply means
  /// no panel: the screen degrades to exactly what it was before, which is the
  /// same quiet-degrade convention the rest of these features use.
  final RuleMatchSearch? onSearchMatches;

  /// Set on the creation path, null on the editing path. See
  /// [RecordingOptionsCommit].
  final RecordingOptionsCommit? commit;

  /// The way on to the Recording Manager, from the bottom of this screen.
  ///
  /// This is the row the contextual sheets gave up when their "Manage
  /// recordings" row became "More options". Without it a viewer who pressed
  /// Record could reach this programme's settings and never the list of
  /// everything else, which is the dead end the owner named on 2026-09-07. Null
  /// where the screen IS the Recording Manager's own editor, because a way to
  /// the place you just came from is noise.
  final VoidCallback? onManageRecordings;

  /// Injected so tests are not at the mercy of the wall clock.
  final DateTime Function()? nowProvider;

  /// Every option row carries a key of `recordingOption:<id>`. See the
  /// three-doors test, which reads the set of ids off each door and compares
  /// them.
  static const String rowKeyPrefix = 'recordingOption:';

  const RecordingOptionsScreen({
    super.key,
    required this.title,
    this.league,
    required this.options,
    this.onChanged,
    this.onStopRecording,
    this.onSearchMatches,
    this.commit,
    this.onManageRecordings,
    this.nowProvider,
  });

  @override
  State<RecordingOptionsScreen> createState() => _RecordingOptionsScreenState();
}

/// The keep-at-most ladder from §2, verbatim. 0 is "keep them all" and leads,
/// because it is the default.
const List<int> _keepChoices = <int>[0, 1, 2, 3, 4, 5, 10, 25];

/// The note under Keep at most where the server keeps: the holding line from
/// its counts, and TiVo's sentence when the rule is full. Null for neither.
String? keepAtMostNote(RecordingRuleOptions options) {
  final parts = <String>[
    if (RecentlyDeletedWords.ruleHolding(options.heldCount, options.keptCount)
        case final holding?)
      '$holding.',
    if (options.keepFullNote != null) RecentlyDeletedWords.ruleFull,
  ];
  return parts.isEmpty ? null : parts.join(' ');
}

/// How long the recorder keeps sweeping the guide before it gives up, in days.
///
/// 0 leads and is the default, and it is not "off": it means however long the
/// server usually looks, which on this household's server is a fortnight. A
/// newly made rule inherits that rather than having this screen's opinion
/// stamped on it, and TIVO 3b is the reason the row exists at all -- a rule
/// with nothing on yet is being patient, and the viewer is allowed to say how
/// patient.
///
/// The ladder stops at a year. The route accepts any number at all (9999 was
/// taken without complaint on 2026-09-13), so the restraint here is the
/// client's: a number nobody would choose from a sofa is not a choice.
const List<int> _patienceChoices = <int>[0, 7, 14, 30, 60, 90, 180, 365];

/// The smallest picture the rule will settle for, in lines. 0 leads and means
/// whatever the channel sends, which is the right default in a house where
/// half the channels are over the air: a floor that rejects a standard-
/// definition airing turns a rule that would have caught the programme into a
/// rule that quietly does not.
const List<int> _qualityFloorChoices = <int>[0, 480, 720, 1080, 2160];

/// How many matches of each kind the panel lists before it says "and N more".
/// Three is enough to recognise a pattern from a sofa without pushing the rows
/// underneath off the screen; the headline still counts every one of them.
const int _matchesPerGroup = 3;

/// One line in the column. Either a value that cycles ([onNext]/[onPrevious])
/// or a plain action ([onActivate]); [note] is explanatory text that hangs
/// under the row and is never itself focusable.
class _RowSpec {
  final String id;
  final String label;
  final String? value;
  final String? note;
  final bool isDestructive;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onActivate;

  const _RowSpec({
    required this.id,
    required this.label,
    this.value,
    this.note,
    this.isDestructive = false,
    this.onNext,
    this.onPrevious,
    this.onActivate,
  });

  VoidCallback? get select => onActivate ?? onNext;
}

class _RecordingOptionsScreenState extends State<RecordingOptionsScreen> {
  late RecordingRuleOptions _options;

  /// Keyed by [_RowSpec.id] rather than by index, so a row appearing or
  /// disappearing (the scope offer does, once it is taken) never moves focus
  /// onto a different setting.
  final Map<String, FocusNode> _nodes = <String, FocusNode>{};

  /// The rows of the most recent build, for Up/Down to walk.
  List<_RowSpec> _rows = const <_RowSpec>[];

  /// The raw search results behind the matches panel, fetched **once**. The
  /// sport qualifier is applied locally by [buildRuleMatchPreview], so changing
  /// it re-answers "what does this match?" instantly and without another round
  /// trip -- which is what makes the row worth cycling through.
  List<UnifiedSearchResult>? _matchResults;
  bool _matchesLoading = false;

  /// Held so the repository's own "is the plugin here?" caching survives a
  /// sport change.
  UnifiedSearchRepository? _searchRepo;

  /// True once the search has come back saying it cannot be done here at all
  /// (no Unified Search plugin). Distinct from an empty result, which is a real
  /// "nothing on yet".
  bool _matchesUnavailable = false;

  /// True while the creation action is in flight, so a second press cannot
  /// make a second rule.
  bool _committing = false;

  /// False until focus has actually been moved by a key press. The very first
  /// autofocus must not scroll, or it would centre the top row and push the
  /// matches panel off the top of the screen -- the one thing the viewer opened
  /// this editor to read.
  bool _focusHasMoved = false;

  @override
  void initState() {
    super.initState();
    _options = widget.options;
    _loadMatches();
  }

  DateTime get _now => widget.nowProvider?.call() ?? DateTime.now();

  /// The viewer's own clock format, so a match reads the same here as it does
  /// in the guide. Falls back to 12-hour when preferences are not registered,
  /// which is only ever the case in a bare widget test.
  String _formatTime(DateTime dt) {
    var use24Hour = false;
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      use24Hour =
          GetIt.instance<UserPreferences>().get(UserPreferences.use24HourClock);
    }
    return formatClockTime(dt, use24Hour: use24Hour);
  }

  /// The search the panel will use, or null for no panel at all.
  ///
  /// The self-wired fallback only ever applies to a TVHeadend phrase rule. A
  /// Jellyfin series timer is keyed on a series id, not on text, so a phrase
  /// search would list airings it does not actually match and, worse, would
  /// flag description-only mentions as unintended when such a timer never
  /// records them. Better no preview than a confidently wrong one.
  ///
  /// Gated on [RecordingRuleOptions.usesPhraseMatching] rather than on the
  /// sport row's capability: an already-saved phrase rule hides that row
  /// (nothing server-side stores the qualifier yet) but the preview is exactly
  /// what such a rule most needs -- it is how the viewer sees that "Lions"
  /// also catches "Wild Paws 24/7".
  RuleMatchSearch? get _effectiveSearch {
    final injected = widget.onSearchMatches;
    if (injected != null) return injected;
    if (!_options.usesPhraseMatching) return null;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return null;
    final repo = _searchRepo ??=
        UnifiedSearchRepository(GetIt.instance<MediaServerClient>());
    return repo.matchesFor;
  }

  Future<void> _loadMatches() async {
    final search = _effectiveSearch;
    final phrase = widget.title.trim();
    if (search == null || phrase.isEmpty) return;
    setState(() => _matchesLoading = true);
    List<UnifiedSearchResult>? results;
    try {
      results = await search(phrase);
    } catch (_) {
      // Degrade quietly, exactly as UnifiedSearchRepository does: a rule editor
      // that threw because a preview failed would be worse than no preview.
      results = null;
    }
    if (!mounted) return;
    setState(() {
      _matchesLoading = false;
      _matchResults = results;
      _matchesUnavailable = results == null;
    });
  }

  /// Null while nothing has been asked or the answer has not arrived.
  RuleMatchPreview? get _preview {
    if (_matchesUnavailable) return RuleMatchPreview.unavailablePreview;
    final results = _matchResults;
    if (results == null) return null;
    return buildRuleMatchPreview(
      results: results,
      phrase: widget.title,
      options: _options,
      nowUtc: _now.toUtc(),
      limitPerGroup: _matchesPerGroup,
    );
  }

  @override
  void didUpdateWidget(covariant RecordingOptionsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options) _options = widget.options;
  }

  @override
  void dispose() {
    for (final n in _nodes.values) {
      n.dispose();
    }
    super.dispose();
  }

  FocusNode _nodeFor(String id) =>
      _nodes.putIfAbsent(id, () => NamedFocusNode(debugLabel: 'RecordingOptions:$id'));

  /// The word this kind of rule uses for one airing.
  ///
  /// A rule that follows a series catches episodes. A rule that watches for a
  /// phrase catches showings, which is what the manager row and the server
  /// both call them, and a game is not an episode of anything. One setting may
  /// not be described two ways on two screens, so the row borrows the word the
  /// rest of the app already uses for the rule it is editing.
  bool get _showings => _options.kind == RecordingRuleKind.watchForRule;

  /// "New episodes only", or "New showings only" on a Watch For rule.
  String _newOnlyLabel(AppLocalizations l10n) => _showings
      ? l10n.recordingOptionsNewShowingsOnly
      : l10n.recordingOptionsNewEpisodesOnly;

  void _apply(RecordingRuleOptions next) {
    setState(() => _options = next);
    widget.onChanged?.call(next);
  }

  /// Step through a fixed ladder of choices, wrapping at both ends so a
  /// D-pad can always get anywhere without hunting for a picker.
  T _step<T>(List<T> choices, T current, int delta) {
    final i = choices.indexOf(current);
    final from = i < 0 ? 0 : i;
    final next = (from + delta) % choices.length;
    return choices[next < 0 ? next + choices.length : next];
  }

  // --- the rows -----------------------------------------------------------

  List<_RowSpec> _buildRows() {
    final l10n = AppLocalizations.of(context);
    final caps = _options.capabilities;
    final rows = <_RowSpec>[];

    // The action, on the creation path only, and first so that it is what the
    // cursor lands on. One Select here does the obvious thing with the
    // defaults showing underneath; Down walks into them. Nothing below it is
    // blank, which is the whole point of putting the defaults in the model
    // rather than in a form.
    final commit = widget.commit;
    if (commit != null) {
      rows.add(_RowSpec(
        id: 'commit',
        label: commit.label,
        value: commit.subLabel,
        onActivate: () => unawaited(_runCommit(commit)),
      ));
    }

    // Leads on a Watch For rule, because it is the setting the owner asked for
    // and the one that decides whether a programme is caught at all: "make the
    // pass recorder agnostic, it should favor local Antenna channels, but a
    // series, movie or show that is actually available on IPTV should be
    // grabbed" (2026-09-13), and then, asked how to control it, three choices
    // per rule in the Recording Manager.
    //
    // It replaced a one-way "also record it from ..." offer that could widen a
    // rule and never narrow it again, and that read its wording off a client
    // map. Every string on this row is the server's: the value's label, and
    // the sentence under it. It never appears beside the sport row, because
    // only a Watch For rule has one and only a phrase rule has the other.
    if (caps.source && _options.sourceOptions.length > 1) {
      rows.add(_RowSpec(
        id: 'source',
        label: l10n.recordingOptionsRecordFrom,
        value: _options.sourceLabel,
        note: _options.sourceDescription,
        onNext: () => _stepSource(1),
        onPrevious: () => _stepSource(-1),
      ));
    }

    // How long it keeps looking, and how good a picture it will settle for.
    // Both sit next to "Record from" because all three answer the same
    // question -- how hard does this rule look, and where -- and because the
    // server takes the pair through one route and refuses them on every other
    // kind of rule, so they appear and disappear together.
    if (caps.patienceAndQuality) {
      rows.add(_RowSpec(
        id: 'patience',
        label: l10n.recordingOptionsKeepLookingFor,
        value: _options.patienceLabel,
        note: l10n.recordingOptionsKeepLookingForNote,
        onNext: () => _apply(_options.copyWith(
          patienceDays: _step(_patienceChoices, _options.patienceDays, 1),
        )),
        onPrevious: () => _apply(_options.copyWith(
          patienceDays: _step(_patienceChoices, _options.patienceDays, -1),
        )),
      ));
      rows.add(_RowSpec(
        id: 'qualityFloor',
        label: l10n.videoQualityTitle,
        value: _options.qualityFloorLabel,
        // Says the cost out loud rather than only the benefit. A floor is the
        // one setting on this screen whose effect is a programme NOT being
        // recorded, and a household on an aerial meets that every day.
        note: _options.qualityFloorHeight <= 0
            ? null
            : l10n.recordingOptionsQualityFloorNote,
        onNext: () => _apply(_options.copyWith(
          qualityFloorHeight:
              _step(_qualityFloorChoices, _options.qualityFloorHeight, 1),
        )),
        onPrevious: () => _apply(_options.copyWith(
          qualityFloorHeight:
              _step(_qualityFloorChoices, _options.qualityFloorHeight, -1),
        )),
      ));
    }

    // Leads, because on a phrase rule it is the setting that decides whether
    // the rule is any good. TIVO §3, from TiVo's own WishList manual: "the
    // Keyword GIANTS with category Football would find Giants football games,
    // but not Giants baseball games." A team was never a type of its own -- it
    // was a keyword plus a category, and this row is the category half.
    if (caps.sport) {
      rows.add(_RowSpec(
        id: 'sport',
        label: l10n.recordingOptionsOnlyWhenIts,
        value: _options.sport.label,
        // Says which of "the app narrows the list" and "the recorder skips it"
        // is actually happening. See RecordingRuleOptions.sportIsEnforced.
        note: _options.sportCaveat(),
        onNext: () => _apply(_options.copyWith(
          sport: _step(SportFilter.values, _options.sport, 1),
        )),
        onPrevious: () => _apply(_options.copyWith(
          sport: _step(SportFilter.values, _options.sport, -1),
        )),
      ));
    }

    if (caps.episodes) {
      // the owner, 2026-09-07: "every episode should trigger an are you sure type
      // dialog." Going from "new episodes only" to "new episodes and repeats"
      // is the one row here that can quietly fill the disk -- a marathon
      // channel of old episodes is exactly the shape that motivated the
      // new-only default in the first place. Turning it back OFF needs no
      // confirmation: that direction is always safe (TIVO §7 rule 4, mistakes
      // stay cheap).
      Future<void> toggle() async {
        final turningOn = _options.episodes == EpisodeSelection.newOnly;
        if (turningOn && !await _confirmEveryEpisode()) {
          return;
        }
        _apply(_options.copyWith(
          episodes: turningOn
              ? EpisodeSelection.newAndRepeats
              : EpisodeSelection.newOnly,
        ));
      }
      rows.add(_RowSpec(
        id: 'episodes',
        label: l10n.episodes,
        value: switch (_options.episodes) {
          EpisodeSelection.newOnly => _newOnlyLabel(l10n),
          EpisodeSelection.newAndRepeats => _showings
              ? l10n.recordingOptionsNewShowingsAndRepeats
              : l10n.recordingOptionsNewEpisodesAndRepeats,
        },
        // The model owns this sentence: "new only" is a request, not a
        // promise, on guide sources with no repeat metadata.
        note: _options.newOnlyCaveat(),
        onNext: () => unawaited(toggle()),
        onPrevious: () => unawaited(toggle()),
      ));
    }

    // The same fact, on a rule nothing here can change it on.
    //
    // the owner, 2026-09-13, of a Watch For rule: "lakeside state spartans recording
    // manager doesnt have a new or repeats option". It had none because the
    // rule list dropped the field on the way out of the server, so there was
    // nothing to draw -- and because there is genuinely no route that would
    // take the write. Both halves are answered here: the fact is stated, and
    // the reason it is a statement is said under it. This is the choice
    // priority already makes on the same kind of rule -- the value is real and
    // shown, and a control that would move nothing is not drawn.
    //
    // Deliberately NOT inside `if (caps.episodes)`: that branch is the
    // control, this is its absence explained, and exactly one of the two is
    // ever on screen.
    final episodesStatement = _options.episodesStatement;
    if (!caps.episodes && episodesStatement != null) {
      rows.add(_RowSpec(
        id: 'episodesStatement',
        label: l10n.episodes,
        value: episodesStatement,
        note: _options.episodesStatementNote,
      ));
    }

    if (caps.channel) {
      void toggle() => _apply(_options.copyWith(
            channelScope: _options.channelScope == ChannelScope.anyChannel
                ? ChannelScope.thisChannelOnly
                : ChannelScope.anyChannel,
          ));
      // Never display a scope that was not enforced: this reads the guarded
      // getter, never `channelLabel` directly.
      final channelLabel = _options.enforcedChannelLabel;
      rows.add(_RowSpec(
        id: 'channel',
        label: l10n.recordingOptionsChannel,
        value: switch (_options.channelScope) {
          ChannelScope.anyChannel => l10n.recordingOptionsAnyChannel,
          ChannelScope.thisChannelOnly => channelLabel == null
              ? l10n.recordingOptionsOneChannelOnly
              : l10n.recordingOptionsChannelOnly(channelLabel),
        },
        onNext: toggle,
        onPrevious: toggle,
      ));
    }

    // Where the server keeps (2026-10-05), Keep at most is its own,
    // keep-aware one and is offered on every kind of rule it takes it for.
    final serverKeeps = _options.keepingOnServer;
    if (caps.keepAtMost || serverKeeps) {
      rows.add(_RowSpec(
        id: 'keepAtMost',
        label: l10n.recordingOptionsKeepAtMost,
        value: _options.keepAtMostLabel,
        // TiVo: with Keep until I delete, "recording will stop after three
        // episodes until you delete one". Said where it is true.
        // The rule's detail line ("Holding 7, 2 kept", from the server's
        // counts), then the full sentence where it is true.
        note: serverKeeps
            ? keepAtMostNote(_options)
            : null,
        onNext: () => _apply(_options.copyWith(
          keepAtMost: _step(_keepChoices, _options.keepAtMost, 1),
        )),
        onPrevious: () => _apply(_options.copyWith(
          keepAtMost: _step(_keepChoices, _options.keepAtMost, -1),
        )),
      ));
    }

    // TiVo's OnePass "Keep until: Space needed / Until I delete" (BOLT
    // Viewer's Guide p.9), straight after Keep at most as on TiVo. the owner,
    // 2026-10-05: on Watch For, team and series rules alike, and only when
    // the rule is set to it. Drawn only where the rule's own row said the
    // server takes the write, so an older server shows the screen as before.
    // Applies as it is changed, like every other row; no question, because it
    // destroys nothing and the same row undoes it.
    if (serverKeeps) {
      void toggle() => _apply(_options.copyWith(
            keepUntilDeleted: !_options.keepUntilDeleted,
          ));
      rows.add(_RowSpec(
        id: 'keepUntil',
        label: RecentlyDeletedWords.ruleKeepLabel,
        value: _options.keepUntilDeleted
            ? RecentlyDeletedWords.ruleKeepUntilIDelete
            : RecentlyDeletedWords.ruleKeepSpaceNeeded,
        note: _options.keepUntilDeleted
            ? RecentlyDeletedWords.ruleKeepNoteOn
            : RecentlyDeletedWords.ruleKeepNoteOff,
        onNext: toggle,
        onPrevious: toggle,
      ));
    }

    // How early it starts and how long it keeps going. the owner, 2026-09-24:
    // "add padding, make what you suggested default, and the rest of the pad
    // selectable in the unified recording manager". The usual for the kind of
    // rule is the one marked "(usual)", so a viewer can always find their way
    // back to it; the choices, the labels and the sentence underneath all come
    // from the model, so the rows and the tests read one source.
    //
    // Same row ids as before, so every door still offers the same set.
    if (caps.padding) {
      rows.add(_RowSpec(
        id: 'startEarly',
        label: l10n.recordingOptionsStartEarly,
        value: _options.startEarlyLabel,
        onNext: () => _apply(_options.stepStartEarly(1)),
        onPrevious: () => _apply(_options.stepStartEarly(-1)),
      ));
      rows.add(_RowSpec(
        id: 'stopLate',
        label: l10n.recordingOptionsStopLate,
        value: _options.stopLateLabel,
        note: _options.paddingNote(),
        onNext: () => _apply(_options.stepStopLate(1)),
        onPrevious: () => _apply(_options.stepStopLate(-1)),
      ));
    }

    // No Priority row, ever (the owner, 2026-11-22, on the design drift review H4:
    // "list order only"). TIVO-DESIGN-PRINCIPLES §7 rule 6: one ordered list
    // beats any weighting scheme, and the Recording Manager's list IS that
    // list. A level on the rule told the viewer a second thing decides a
    // clash. The recorders still store a level, but only the Manager's Move
    // writes it, from the row's place in the list (rule_priority_order.dart),
    // so this sheet never offers one and never sends one.


    // Nothing exists yet on the creation path, so there is nothing to stop.
    // Offering the row there would be a destructive control that acts on a
    // rule the viewer has not made, which is worse than useless.
    if (widget.commit == null) {
      rows.add(_RowSpec(
        id: 'stop',
        label: _isRequest
            ? l10n.recordingOptionsCancelThisRequest
            : l10n.recordingOptionsStopThisShow,
        isDestructive: true,
        onActivate: _confirmStop,
      ));
    }

    final manage = widget.onManageRecordings;
    if (manage != null) {
      rows.add(_RowSpec(
        id: 'manage',
        label: l10n.recordingOptionsManageAll,
        value: l10n.recordingOptionsManageAllValue,
        onActivate: manage,
      ));
    }

    return rows;
  }

  /// Runs the creation action with whatever is on screen, then leaves.
  ///
  /// Locked while it is in flight, because the row that creates a standing
  /// rule is the row a double press makes two of (spec 5.4). A false answer
  /// leaves the screen exactly as it was: the viewer is still looking at the
  /// settings they chose, and can press again.
  Future<void> _runCommit(RecordingOptionsCommit commit) async {
    if (_committing) return;
    setState(() => _committing = true);
    var created = false;
    try {
      created = await commit.onCommit(_options);
    } finally {
      if (mounted) setState(() => _committing = false);
    }
    if (created && mounted) Navigator.of(context).maybePop();
  }

  /// One step through the server's own list of sources, wrapping at both ends.
  ///
  /// The row stays put and keeps focus: this is a value that cycles in place,
  /// exactly like every other row on this screen, not an offer that disappears
  /// once taken.
  void _stepSource(int delta) {
    final next = _options.stepSource(delta);
    if (next == null) return;
    // The coverage sentence the server wrote describes the setting being
    // stepped away from, so it goes with it. The chosen option's own label
    // stands in until the rule is read back.
    _apply(_options.copyWith(
      sourcePreference: next,
      clearCoverageLabel: true,
    ));
  }

  /// A Seerr request is not a recording, so it must never be talked about as
  /// one -- it is asked for, and it is cancelled.
  bool get _isRequest => _options.kind == RecordingRuleKind.seerrRequest;

  /// "Are you sure?" for switching a rule to every episode, repeats included.
  ///
  /// Names the consequence in plain words rather than asking abstractly, and
  /// says what the keep-at-most cap will actually hold, because that cap is
  /// what stops "every episode" from meaning "until the disk is full".
  Future<bool> _confirmEveryEpisode() async {
    final l10n = AppLocalizations.of(context);
    final keep = _options.keepAtMost;
    // The glass question box of this section. "New only" is the answer that
    // changes nothing, so it comes first and holds focus, which is where the
    // television's own dialog put the ring.
    final confirmed = await showLiveTvConfirmDialog(
      context,
      title: l10n.recordingOptionsRepeatsTitle,
      message: keep > 0
          ? l10n.recordingOptionsRepeatsKeeps(keep)
          : l10n.recordingOptionsRepeatsKeepsAll,
      keepLabel: _newOnlyLabel(l10n),
      confirmLabel: l10n.recordingOptionsRecordRepeats,
      confirmDestructive: false,
    );
    return confirmed ?? false;
  }

  Future<void> _confirmStop() async {
    // "Keep recording" comes first and holds focus: one reflexive Select
    // must never be the press that tears the rule down.
    final l10n = AppLocalizations.of(context);
    final confirmed = await showLiveTvConfirmDialog(
      context,
      title: _isRequest
          ? l10n.recordingManagerCancelRequestTitle(widget.title)
          : l10n.recordingOptionsStopTitle(widget.title),
      message: _isRequest
          ? l10n.recordingManagerNoLongerRequested
          : l10n.recordingOptionsStopMessage,
      keepLabel: _isRequest
          ? l10n.contextMenuDeleteConfirmKeep
          : l10n.keepRecording,
      confirmLabel: _isRequest
          ? l10n.recordingManagerCancelRequest
          : l10n.recordingOptionsStopRecording,
    );
    if (confirmed != true || !mounted) return;
    widget.onStopRecording?.call();
    if (mounted) Navigator.of(context).maybePop();
  }

  // --- keys ---------------------------------------------------------------

  KeyEventResult _rowKey(int index, KeyEvent event) {
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) {
        LiveSoundCues.back();
        Navigator.of(context).maybePop();
      }
      return KeyEventResult.handled;
    }
    if (index >= _rows.length) return KeyEventResult.ignored;
    final row = _rows[index];
    final selected = handleOneShotSelect(event, () {
      final action = row.select;
      if (action == null) return;
      LiveSoundCues.select();
      action();
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      _focusHasMoved = true;
      if (index > 0) _nodeFor(_rows[index - 1].id).requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      _focusHasMoved = true;
      if (index < _rows.length - 1) _nodeFor(_rows[index + 1].id).requestFocus();
      return KeyEventResult.handled;
    }
    // Left/Right step the value. On an action row they mean nothing, but they
    // are still swallowed so they never leak to whatever is underneath.
    if (key.isLeftKey) {
      row.onPrevious?.call();
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      row.onNext?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // --- build --------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    _rows = _buildRows();
    final preview = _preview;
    final coverage = _options.coverageSentence();
    // The panel is offered whenever a search was wired up at all. A rule kind
    // with no phrase to search (a Jellyfin series timer keyed on a series id)
    // simply never gets one passed.
    final showMatches =
        _effectiveSearch != null && widget.title.trim().isNotEmpty;

    // The shared Live TV section shell. Back lives in the ONE fixed leading
    // position it puts there, exactly as the screen that leads here does, and
    // the ground behind this editor is the same ground as the list it was
    // opened from -- the picture when one is playing, the app's backdrop
    // otherwise. This screen was a bare Row inside the body, which is what
    // made it sit on a different grid from the rest of the app.
    //
    // Back is a traversal stop, never the landing spot: the RequestInitialFocus
    // below still names the first option row explicitly, and ScreenBackButton
    // does not autofocus, so opening this screen still lands on the first
    // setting rather than on Back (or, far worse, on "Stop recording this
    // show").
    return LiveTvSectionScaffold(
      title: AppLocalizations.of(context).recordingOptionsTitle,
      // Live TV by construction: this screen exists only for a server that
      // serves it, so the home bar draws its Live TV entries on a cold start
      // too. See [NavAvailabilityMemo].
      knownHasLiveTv: true,
      body: RequestInitialFocus(
        // Name the target explicitly. Left to its own devices the generic
        // route focus grab walks the scope and lands on the LAST focusable
        // descendant, which on this screen is "Stop recording this show" --
        // one Select away from tearing down the rule the viewer opened the
        // screen to inspect. §7 rule 4: mistakes stay cheap, so don't park
        // the cursor on the expensive one.
        targetNode: _rows.isEmpty ? null : _nodeFor(_rows.first.id),
        // ONE scrolling column, header included.
        //
        // the owner, 2026-09-07: "the entries dont automatically resize like the
        // rest of the interface." The name, the rule's own sentence and the
        // coverage line used to be pinned above an Expanded list. They are
        // content, not chrome -- they wrap, so they grow with the viewer's
        // font size -- and pinning them meant that at a large text size they
        // ate the whole viewport and the list under them was handed a
        // negative height. Putting them in the list makes the screen taller
        // instead of squeezing it, which is what every other screen in the
        // app does with its own content.
        child: ListView(
          // The app shell's gutter, taken from the sibling screen rather
          // than the Live TV overlay's 96pt full-bleed margin. The bottom
          // adds LiveTvRowLift.listEndRoom: the last row here is "Stop
          // recording", which lifts and casts the focus shadow like every
          // other row, and against a bare 24 pt margin the viewport cut that
          // shadow off (the owner, 2026-09-25, of the Recording Manager: "clips the
          // screen when items lift to show selection"; same list, same end).
          padding: EdgeInsets.fromLTRB(32, 16, 32, 24 + LiveTvRowLift.listEndRoom),
          children: [
            // The show's name. It used to share a hand-rolled header row
            // with the back button at a 44pt overlay title size; the name
            // now sits at the head of the content and the screen's own
            // name is in the app bar, which is where every other screen in
            // the app puts it.
            Text.rich(
              TextSpan(
                text: widget.title,
                children: [
                  if (widget.league != null)
                    TextSpan(
                      text: '  ${widget.league}',
                      style: TextStyle(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
              // Let it wrap rather than be ellipsed away at a larger UI
              // scale.
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeLg,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            // The rule in one sentence, naming what it is for. On a phrase
            // rule this is where "Recording anything matching Lions"
            // becomes readable as the over-match it is.
            Text(
              _options.summaryLine(subject: widget.title),
              // This sentence IS the explanation of the rule; three lines
              // so it still finishes at a large UI scale.
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeSm,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 10),
            // Coverage is always surfaced, never implied -- and in the
            // server's words. A rule the server wrote no sentence for gets no
            // banner at all rather than one made up here.
            if (coverage != null) ...[
              _CoverageBanner(text: coverage),
              const SizedBox(height: 16),
            ] else
              const SizedBox(height: 16),
            // What it matches comes before what you can change to it.
            // the owner, 2026-09-07: "ensure theres a way the user knows
            // what is going on."
            if (showMatches)
              RuleMatchesPanel(
                preview: preview,
                loading: _matchesLoading,
                sport: _options.sport,
                // The caveat about who enforces the sport hangs under
                // the "Only when it's" row itself, where the choice is
                // made. Repeating it here would be two voices saying
                // the same thing.
                formatTime: _formatTime,
                nowLocal: _now,
              ),
            for (var i = 0; i < _rows.length; i++)
              _OptionRow(
                // Prefixed so the one invariant this whole design rests on can
                // be checked from a test: the same rule reached through any of
                // the three doors shows the same option rows. Scraping bare
                // ids picked up every other keyed widget on the screen.
                key: ValueKey('${RecordingOptionsScreen.rowKeyPrefix}${_rows[i].id}'),
                focusNode: _nodeFor(_rows[i].id),
                spec: _rows[i],
                autofocus: i == 0,
                allowScrollIntoView: () => _focusHasMoved,
                onKeyEvent: (e) => _rowKey(i, e),
                onTap: () {
                  final action = _rows[i].select;
                  if (action == null) return;
                  LiveSoundCues.select();
                  action();
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// The coverage sentence, given its own weight at the top of the column so it
/// reads as a statement about the rule rather than as fine print.
class _CoverageBanner extends StatelessWidget {
  final String text;
  const _CoverageBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    // One pane, drawn once near the head of the column -- so it really does
    // pick up the viewer's glass theme (recordingSurface, the same call
    // Settings reaches through adaptiveListSection).
    return SizedBox(
      width: double.infinity,
      child: recordingSurface(
        context,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Text(
            text,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.8),
              fontSize: AppTypography.fontSizeSm,
              height: 1.35,
            ),
          ),
        ),
      ),
    );
  }
}

/// One row: label left, current value right, one unmistakable focus state.
/// Same geometry and timings as the record sheet's rows so the two screens
/// feel like one product.
class _OptionRow extends StatefulWidget {
  final FocusNode focusNode;
  final _RowSpec spec;
  final bool autofocus;

  /// Answers false for the very first, automatic focus. Scrolling the top row
  /// to the middle of the viewport on entry would push the matches panel above
  /// it off the screen, which is the opposite of what this screen is for.
  ///
  /// A callback rather than a value because focus moves without rebuilding this
  /// row's parent, so a captured bool would go stale after the first press.
  final bool Function() allowScrollIntoView;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback onTap;

  const _OptionRow({
    super.key,
    required this.focusNode,
    required this.spec,
    required this.autofocus,
    required this.onKeyEvent,
    required this.onTap,
    required this.allowScrollIntoView,
  });

  @override
  State<_OptionRow> createState() => _OptionRowState();
}

class _OptionRowState extends State<_OptionRow> {
  bool _focused = false;

  /// The caret's reserved slot, grown with the text size. Wide enough for
  /// the arrow at the label's size.
  static const double _caretSlot = 16;

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final labelColor = spec.isDestructive
        ? AppColorScheme.statusError
        : AppColorScheme.onSurface;
    final note = spec.note;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          // FocusableWrapper is the app's shared focus primitive: one focus
          // state (TIVO §5), the viewer's own focus colour, a ring only when
          // the input mode calls for one, and activation on click, tap AND
          // select. This row used to hand-roll all of it, which is how the
          // editor ended up with a different focus ring from the list that
          // opens it.
          //
          // It spans the screen between the gutters, so it lifts through
          // LiveTvRowLift, which caps the growth well inside the gutter; the
          // wrapper lights it and draws the ring when one is wanted.
          child: LiveTvRowLift(
            focusNode: widget.focusNode,
            child: FocusableWrapper(
              focusNode: widget.focusNode,
              autofocus: widget.autofocus,
              onSelect: widget.onTap,
              onKeyEvent: (_, e) => widget.onKeyEvent(e),
              onFocusChange: (f) {
                if (_focused == f || !mounted) return;
                setState(() => _focused = f);
                if (f && widget.allowScrollIntoView()) {
                  // The app's one focus glide (it used to be a 120 ms
                  // ease-out of this row's own, beside the wrapper's 150 and
                  // the manager's 160; the owner, 2026-09-25: "the scrolling of
                  // focus on all glass panels is jerky"). Reduce Motion
                  // jumps instead of gliding; the glide reads that itself,
                  // from the same system flag the section shell reads.
                  FocusGlide.reveal(context, alignment: 0.5);
                }
              },
              // FocusableWrapper's own autoScroll is deliberately OFF. It reads
              // its flag at build time, and `allowScrollIntoView` has to be asked
              // at FOCUS time: the screen flips it without a rebuild, so a
              // build-time copy would still say "no" on the first press and the
              // list would never follow the cursor down. Scrolling the top row to
              // the middle of the viewport on arrival, meanwhile, would push the
              // matches panel off the screen, which is the opposite of what this
              // screen is for.
              autoScroll: false,
              // The lift is LiveTvRowLift's, above, which reads the viewer's
              // own "expand cards on focus" setting and arrives in one frame
              // under Reduce Motion.
              disableScale: true,
              borderRadius: 12,
              semanticLabel: spec.label,
              child: recordingSurface(
                context,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  child: Row(
                    // Top-aligned: a long label is allowed to wrap and grow the
                    // row rather than being clipped to one line.
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The caret's slot is reserved whether or not it is drawn,
                      // and it grows with the viewer's text size. A bare space
                      // is narrower than the glyph, so without the box the whole
                      // label shifted sideways every time the row took focus.
                      //
                      // An icon, not the bare character it used to be: a bare
                      // '▸' reaches a screen reader as that character, and is
                      // not promised to exist in the tvOS system font.
                      SizedBox(
                        width: scaledForText(context, _caretSlot),
                        child: _focused
                            ? Icon(
                                Icons.arrow_right_rounded,
                                size: scaledForText(context, _caretSlot),
                                color: AppColorScheme.onSurface,
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 5,
                        child: Text(
                          spec.label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: labelColor,
                            fontSize: AppTypography.fontSizeLg,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (spec.value != null)
                        Expanded(
                          flex: 4,
                          child: Text(
                            spec.value!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: AppColorScheme.onSurface
                                  .withValues(alpha: 0.7),
                              fontSize: AppTypography.fontSizeSm,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (note != null)
          Padding(
            // Indented to start under the row's LABEL, not under its caret,
            // and worked out from the same numbers the row above uses (its own
            // 18pt inset, the caret slot, the 12pt gap) so the two stay lined
            // up when the viewer turns the text size up.
            padding: EdgeInsets.fromLTRB(
              18 + scaledForText(context, _caretSlot) + 12,
              0,
              18,
              12,
            ),
            child: Text(
              note,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeXs,
                height: 1.35,
              ),
            ),
          ),
      ],
    );
  }
}
