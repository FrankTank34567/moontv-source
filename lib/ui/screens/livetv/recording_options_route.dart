/// The one destination, and the only way in.
///
/// the owner, 2026-09-13: *"I should be able to change all the settings of a
/// recording in a couple of ways"* -- while making it, from the Recording
/// Manager, and from the record button in the guide or during playback. Three
/// doors, one room. This file is the room's only door frame: every caller goes
/// through [openRecordingOptions], so a setting cannot appear on one route and
/// not another. Two openers would eventually disagree, which is the same
/// reason [RecordingOptionsScreen] is the only editor.
///
/// What it does before showing anything is the part that matters. It asks the
/// one shared list whether this title is already being recorded:
///
///  * **Already being recorded** -- the editing path. The rule's real stored
///    values fill the rows, every change applies as it is made, and the last
///    row stops it. Exactly what the Recording Manager shows, because it is
///    literally the same screen with the same arguments.
///  * **Not yet** -- the creation path. The action holds focus at the top with
///    the defaults filled in beneath it as current values, so one Select does
///    the obvious thing and Down walks into the options. Never a blank form
///    (TIVO-DESIGN-PRINCIPLES.md 2: accepting the defaults is one Select).
///
/// The lookup is [SeriesRuleController], which reads the same merged list the
/// Recording Manager reads, so a programme cannot be "not recording" here and
/// recording there.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/recording_rule_options.dart';
import '../../../data/viewmodels/series_rule_controller.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../navigation/destinations.dart';
import 'overlay/live_sound_cues.dart';
import 'recording_options_screen.dart';


/// Which action the door was offering when the viewer asked for more options.
///
/// It decides the words on the action row and nothing else: every one of these
/// ends in the same standing rule, because that is the only thing this server
/// stores settings for. Saying "Record this showing" and then creating a
/// standing rule would be a lie, so the label follows the subject rather than
/// the press that got here.
enum RecordingOptionsIntent {
  /// The viewer was looking at a programme and wants it watched for from now
  /// on. The ordinary case, and the one the record button leads to.
  watchForThis,

  /// The viewer was looking at a sporting event and picked a team. [subject]
  /// is then the team, not the programme.
  watchForTeam,
}

/// Opens the one options screen for [title].
///
/// [intent] only shapes the words on the action row. [league] and [category]
/// are carried through on a team rule so it is filed exactly the way the team
/// tile files one -- the league is what tells two teams sharing a nickname
/// apart.
///
/// Returns when the viewer leaves. Never throws: a server that cannot answer
/// leaves the screen on the creation path with the defaults showing, which is
/// the honest state, rather than putting an error in front of somebody who
/// pressed a record button.
///
/// The screen goes up on the press and finds out behind its own spinner
/// (LV-5). It used to wait for the answer first, with the sheet that led here
/// already closed, so a slow server was a press that did nothing for as long
/// as the request took, and a second press started a second load that stacked
/// a second editor on the first. A press while the screen is already up is
/// dropped, and the spinner is bounded by [recordingOptionsLoadBound].
Future<void> openRecordingOptions(
  BuildContext context, {
  required String title,
  RecordingOptionsIntent intent = RecordingOptionsIntent.watchForThis,
  String? league,
  String? category,
}) async {
  final trimmed = title.trim();
  if (trimmed.isEmpty) return;
  if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
  if (!context.mounted) return;
  // Asked of the route rather than a flag, so a screen removed by anything
  // other than a pop (a go() that replaced the stack) cannot leave the door
  // shut for the rest of the evening.
  if (_openOptionsRoute?.isActive ?? false) return;
  final controller = SeriesRuleController(
    GetIt.instance<MediaServerClient>(),
    trimmed,
  );
  final route = MaterialPageRoute<void>(
    builder: (_) => RecordingOptionsHost(
      controller: controller,
      intent: intent,
      league: league,
      category: category,
    ),
  );
  _openOptionsRoute = route;
  try {
    final left = Navigator.of(context).push(route);
    unawaited(controller.load(bound: recordingOptionsLoadBound));
    await left;
  } finally {
    if (identical(_openOptionsRoute, route)) _openOptionsRoute = null;
    controller.dispose();
  }
}

/// How long the options screen spins before deciding on what it has. The same
/// twenty seconds the channel loader gives a tune.
const Duration recordingOptionsLoadBound = Duration(seconds: 20);

/// The options screen [openRecordingOptions] has up, if any.
Route<void>? _openOptionsRoute;

/// The screen behind [openRecordingOptions], split out so a test can drive it
/// with a controller of its own rather than a live server.
class RecordingOptionsHost extends StatefulWidget {
  final SeriesRuleController controller;
  final RecordingOptionsIntent intent;
  final String? league;
  final String? category;

  /// Where "Manage all recordings" goes. Injected so a test can watch it fire
  /// without a router.
  final VoidCallback? onManageRecordings;

  const RecordingOptionsHost({
    super.key,
    required this.controller,
    this.intent = RecordingOptionsIntent.watchForThis,
    this.league,
    this.category,
    this.onManageRecordings,
  });

  @override
  State<RecordingOptionsHost> createState() => _RecordingOptionsHostState();
}

class _RecordingOptionsHostState extends State<RecordingOptionsHost> {
  /// The editing path's working copy. The editor reports whole values and the
  /// writer needs the previous one to know what moved, so the last value
  /// reported is held here rather than re-read from the controller.
  RecordingRuleOptions? _current;

  /// The creation path's starting values, made ONCE (LV-9). The editor takes a
  /// different options object as a new starting point, and
  /// [RecordingRuleOptions] has no value equality, so defaults built fresh in
  /// every [build] made each rebuild of this host throw away what the viewer
  /// had set before pressing the action.
  final RecordingRuleOptions _creationDefaults =
      RecordingRuleOptions.defaults(RecordingRuleKind.watchForRule);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onRule);
    _current = widget.controller.options;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onRule);
    super.dispose();
  }

  void _onRule() {
    if (!mounted) return;
    setState(() => _current ??= widget.controller.options);
  }

  /// The words on the action row.
  ///
  /// Plainer than the row that got here on purpose. The contextual sheet says
  /// "Watch for this every time" against a programme the viewer is looking at;
  /// this screen has the title at the top of the column already, so the row
  /// says what the press does and lets the heading say what it is about.
  // TODO(l10n)
  String get _commitLabel => switch (widget.intent) {
        RecordingOptionsIntent.watchForTeam =>
          'Watch for every ${widget.controller.title} game',
        RecordingOptionsIntent.watchForThis => 'Watch for this',
      };

  void _manage() {
    final injected = widget.onManageRecordings;
    if (injected != null) {
      injected();
      return;
    }
    unawaited(context.push(Destinations.liveTvWatchingFor));
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final existing = _current ?? controller.options;

    // Still finding out. A spinner rather than a guess: showing the creation
    // path to somebody whose rule already exists would offer to make a second
    // one, and showing the editing path with empty rows would be the blank
    // form this whole design is written against.
    //
    // The spinner holds the focus and answers Back itself (LV-5). It is the
    // first thing on screen now, for as long as the server takes, and over a
    // player route the app shell stands aside for Back, so a spinner with
    // nothing focused would leave Menu with nobody to hear it.
    if (controller.state == SeriesRuleState.loading) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Focus(
          autofocus: true,
          debugLabel: 'RecordingOptions:loading',
          onKeyEvent: (_, event) {
            if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
            if (event is KeyDownEvent) {
              LiveSoundCues.back();
              unawaited(Navigator.of(context).maybePop());
            }
            return KeyEventResult.handled;
          },
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (existing != null) {
      return RecordingOptionsScreen(
        title: controller.title,
        options: existing,
        onManageRecordings: _manage,
        onChanged: (updated) {
          final previous = existing;
          _current = updated;
          unawaited(controller.applyOptions(previous, updated));
        },
        onStopRecording: () => unawaited(controller.stopRecording()),
      );
    }

    // The creation path. The defaults are the model's, not this file's, so the
    // values on screen are the same ones a one-press record would have used.
    return RecordingOptionsScreen(
      title: controller.title,
      options: _creationDefaults,
      onManageRecordings: _manage,
      commit: RecordingOptionsCommit(
        label: _commitLabel,
        // TODO(l10n)
        subLabel: controller.blockedReason ?? 'From now on',
        onCommit: (chosen) => controller.create(chosen: chosen),
      ),
    );
  }
}
