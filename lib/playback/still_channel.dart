/// Which live channels are a picture that stands still for hours, for OLED
/// protection (OledPicture, lib/ui/widgets/oled/oled_shift.dart).
library;

import 'package:server_core/server_core.dart';

import '../data/viewmodels/live_tv_guide_view_model.dart';
import '../emergency_alerts/emergency_alert_service.dart';
import '../emergency_alerts/local_station.dart';
import '../ui/widgets/oled/oled_shift.dart';

/// One of the house's own drawn channels (Ship Watch, Plane Watch, Space
/// Watch), by the server's tag ([ShipWatchVariant.drawnTags]) and never by a
/// name: a map or a sky beside a bright panel whose margins are known, so
/// the picture may be walked about in its frame.
bool isDrawnStillChannel(GuideChannel channel) =>
    ShipWatchVariant.drawnRoute(id: channel.id, tags: channel.tags) != null;

/// When [channel] dims with nobody using the remote: a drawn channel late and
/// a little, the house's weather radio (one still card for as long as it is
/// listened to) as the music players do, and every other channel never.
OledRest? restOfChannel(GuideChannel channel) {
  if (isDrawnStillChannel(channel)) return OledRest.watch;
  final radio = EmergencyAlertService.instance.answer.radioListen;
  return pickWeatherRadio([channel], radio) == null ? null : OledRest.listen;
}
