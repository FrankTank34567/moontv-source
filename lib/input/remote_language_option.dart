/// A Now Playing language option command: the system asking the player to
/// turn a subtitle or an audio track on or off.
///
/// Apple's only door for this in a custom player is
/// `MPRemoteCommandCenter.enableLanguageOptionCommand` and
/// `disableLanguageOptionCommand` ("In your handler, change the language
/// option to the new value.",
/// developer.apple.com/documentation/mediaplayer/mpremotecommandcenter/
/// enablelanguageoptioncommand), answering the groups the player published as
/// `MPNowPlayingInfoPropertyAvailableLanguageOptions`
/// (`lib/playback/now_playing_language_options.dart`). Which system control
/// sends it (Siri's "turn on captions", the CC button of the iPhone and iPad
/// Remote, Apple Watch) is not documented, so every arrival writes a probe
/// line on both sides (`MTV-NP lang command ...` natively, `MTV-CMD dispatch
/// src=nowPlaying name=enableLanguageOption ...` here).
///
/// It is not a [RemoteCommand]: a button means the same thing on every
/// screen, and this carries data (which option) that only the player playing
/// it can read. It travels through [RemoteCommandRouter.dispatchLanguageOption]
/// to the topmost screen that is a [LanguageOptionHandler], after the same
/// guards a command gets.
library;

import 'remote_command.dart';

/// Audio or subtitles: Apple's `MPNowPlayingInfoLanguageOptionType`.
enum LanguageOptionKind {
  /// `.audible`: an audio track.
  audible,

  /// `.legible`: subtitles, or captions carried inside the picture.
  legible,
}

/// What the system asked for.
class LanguageOptionCommand {
  const LanguageOptionCommand({
    required this.enable,
    required this.kind,
    this.identifier,
    this.languageTag,
    this.automatic = false,
    this.traits = const <String>[],
    this.setting,
  });

  /// True for `enableLanguageOptionCommand`, false for disable.
  final bool enable;

  final LanguageOptionKind kind;

  /// The option's identifier. Ours when the system picked one of the options
  /// this app published (`audio:<Index>`, `sub:<Index>`, `cc:<id>`); anything
  /// else, or nothing, is an option the system made up.
  final String? identifier;

  /// Its BCP 47 language tag, when it has one.
  final String? languageTag;

  /// Apple's "Automatic" option: "the best legible language option based on
  /// user preferences" (MPChangeLanguageOptionCommandEvent.h).
  final bool automatic;

  /// Its characteristics, in this app's names
  /// ([LanguageOptionWire.traitNames]).
  final List<String> traits;

  /// `none`, `nowPlayingItemOnly` or `permanent`: logged, never acted on. A
  /// choice from the phone is the viewer's choice for this item, exactly as a
  /// choice in the player's own list is, and follows that list's rules.
  final String? setting;

  /// The door's name for the probe line.
  String get name => enable ? 'enableLanguageOption' : 'disableLanguageOption';

  /// Reads the native message. Never throws; a message with no usable kind
  /// is read as subtitles, the one kind every system control offers.
  static LanguageOptionCommand fromWire(Object? payload) {
    final map = payload is Map ? payload : const <Object?, Object?>{};
    String? text(String key) {
      final value = map[key]?.toString();
      return value == null || value.isEmpty ? null : value;
    }

    final traits = map[LanguageOptionWire.traits];
    return LanguageOptionCommand(
      enable: text(LanguageOptionWire.action) != LanguageOptionWire.disable,
      kind: text(LanguageOptionWire.kind) == LanguageOptionWire.audible
          ? LanguageOptionKind.audible
          : LanguageOptionKind.legible,
      identifier: text(LanguageOptionWire.identifier),
      languageTag: text(LanguageOptionWire.languageTag),
      automatic: map[LanguageOptionWire.automatic] == true,
      traits: traits is List
          ? [for (final t in traits) t.toString()]
          : const <String>[],
      setting: text(LanguageOptionWire.setting),
    );
  }

  /// One probe line's worth: kind, id, tag, whether automatic. Never a
  /// display name.
  String describe() =>
      '$name kind=${kind.name} id=${identifier ?? '-'} '
      'tag=${languageTag ?? '-'} auto=${automatic ? 1 : 0} '
      'setting=${setting ?? '-'}';

  @override
  String toString() => 'LanguageOptionCommand(${describe()})';
}

/// A screen that plays something with tracks to choose between.
///
/// Mixed into a [RemoteCommandHandler] already on the router's stack; the
/// router offers a language command to the topmost screen that has this, and
/// checks that screen's [RemoteCommandHandler.remoteCommandGuard] first.
mixin LanguageOptionHandler on RemoteCommandHandler {
  RemoteCommandResult handleLanguageOption(LanguageOptionCommand command);
}

/// Both directions of the wire, shared with
/// `tvos/Runner/Playback/Aether/NowPlayingController.swift` and
/// `AetherPlayerWrapper.swift`, and pinned against them by
/// `test/input/remote_language_option_drift_test.dart`.
abstract final class LanguageOptionWire {
  /// The event on `moonfin/appletv_video_events` that carries a command.
  static const String videoEvent = 'languageOption';

  // A command (native to Dart).
  static const String action = 'action';
  static const String enable = 'enable';
  static const String disable = 'disable';
  static const String kind = 'kind';
  static const String audible = 'audible';
  static const String legible = 'legible';
  static const String identifier = 'id';
  static const String languageTag = 'tag';
  static const String automatic = 'automatic';
  static const String traits = 'traits';
  static const String setting = 'setting';

  // What the card offers (Dart to native), inside setUiMetadata's
  // `nowPlaying` map.
  static const String cardKey = 'languageOptions';
  static const String groups = 'groups';
  static const String current = 'current';
  static const String options = 'options';
  static const String allowEmpty = 'allowEmpty';
  static const String defaultOption = 'default';
  static const String displayName = 'name';

  /// The skip lengths the system's skip commands are labelled with, in
  /// seconds, inside the same `nowPlaying` map.
  static const String skipForwardSeconds = 'skipForwardSeconds';
  static const String skipBackSeconds = 'skipBackSeconds';

  /// Characteristics, by this app's name. The Swift side maps each to its
  /// `MPLanguageOptionCharacteristic...` constant and back.
  static const String traitMainProgram = 'mainProgram';
  static const String traitAuxiliary = 'auxiliary';
  static const String traitForcedOnly = 'forcedOnly';
  static const String traitTranscribesDialog = 'transcribesDialog';
  static const String traitDescribesMusicAndSound = 'describesMusicAndSound';

  static const List<String> traitNames = <String>[
    traitMainProgram,
    traitAuxiliary,
    traitForcedOnly,
    traitTranscribesDialog,
    traitDescribesMusicAndSound,
  ];
}
