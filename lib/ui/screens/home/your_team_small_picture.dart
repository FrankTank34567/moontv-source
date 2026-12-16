/// A followed team's game on now, offered small beside what is playing.
///
/// the owner, 2026-09-27, question 10 of .spec/PICTURE-IN-PICTURE-UX-2026-09-26.md:
/// the your-team card offers "Watch in the small picture" only while
/// something is playing, never as a pop-up. Home is reached from the top
/// menu over the paused picture (the owner, 2026-09-26), so "something is playing"
/// is exactly "this Home is a panel over a player screen that can take a
/// small picture". The row is in the card's press-and-hold menu, beside the
/// card's own Select (which tunes the game big, as it always has). Nothing
/// appears when a game starts (TIVO-DESIGN-PRINCIPLES section 4, "Never
/// interrupt").
library;

import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/channel_source_tags.dart';
import '../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../playback/two_pictures/two_pictures_policy.dart';
import '../../navigation/panel_over_picture.dart';
import '../../widgets/live_tv/program_action_model.dart'
    show watchInSmallPictureLabel;
import 'start_watching_row.dart'
    show
        StartWatchingKind,
        startWatchingChannelId,
        startWatchingIsOnNow,
        startWatchingKindOf;
import 'your_team_cards.dart' show isRecordedTeamCard;

/// The channel a your-team card's game is on, as the small picture takes it,
/// or null when the card is not a game on now with a channel.
SmallPictureChannel? yourTeamGameChannel(AggregatedItem item, {DateTime? now}) {
  if (startWatchingKindOf(item) != StartWatchingKind.yourTeam) return null;
  if (isRecordedTeamCard(item)) return null;
  if (!startWatchingIsOnNow(item, now ?? DateTime.now())) return null;
  final channelId = startWatchingChannelId(item);
  if (channelId == null) return null;
  final raw = item.rawData;
  final number = raw['ChannelNumber']?.toString().trim();
  final name = raw['ChannelName']?.toString().trim();
  return SmallPictureChannel(
    id: channelId,
    name: (name == null || name.isEmpty) ? item.name : name,
    number: (number == null || number.isEmpty) ? null : number,
    // What the resolver needs to open a channel: its id and its type.
    rawData: <String, dynamic>{
      'Id': channelId,
      'Type': 'TvChannel',
      if (name != null && name.isNotEmpty) 'Name': name,
      if (number != null && number.isNotEmpty) 'Number': number,
    },
    // Off the antenna when the server's tags said so for this channel
    // ([ChannelSourceTags]; the house's dotted 1.1 and 1.2 are not), else
    // when its number is 4.1-shaped. Without a number it is taken as
    // internet, and the small picture's own route check converts it after it
    // opens if it turns out to decode on the processor.
    kind: (ChannelSourceTags.overTheAir(channelId) ??
            (number ?? '').contains('.'))
        ? PictureSourceKind.antenna
        : PictureSourceKind.internet,
  );
}

/// The row's label and what it does, or null when it is not offered: not a
/// game on now, nothing playing under this Home, or the game already big or
/// already small.
({String label, Future<void> Function() onSelect})? yourTeamSmallPictureRow(
  BuildContext context,
  AggregatedItem item, {
  DateTime? now,
}) {
  final controller = TwoPicturesController.maybeInstance;
  if (controller == null || !controller.canOffer) return null;
  if (!PanelOverPicture.isPanel(context)) return null;
  final channel = yourTeamGameChannel(item, now: now);
  if (channel == null) return null;
  if (controller.host?.bigChannel?.id == channel.id) return null;
  if (controller.isUp && controller.smallChannel?.id == channel.id) {
    return null;
  }
  return (
    label: watchInSmallPictureLabel,
    onSelect: () async {
      unawaited(controller.showSmall(channel, via: 'team-card'));
      // Back to the programme, with the game small over it: the panel was
      // opened over the paused picture and closing it plays it again.
      if (context.mounted) {
        final navigator = Navigator.of(context);
        if (navigator.canPop()) navigator.pop();
      }
    },
  );
}
