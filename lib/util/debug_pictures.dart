// DIAGNOSTIC ONLY. NEVER IN A RELEASE.
//
// The test remote's `/pictures` endpoint: sets the REAL two pictures and the
// REAL multi-picture grid up for an unattended TV proof (the server scripts
// gates/grid1-1031/tv-proof-grid1.sh), through the same controller calls the
// drawer and the guide make. Everything a viewer does after the set-up (the
// arrows, Select, a hold, Back, the guide) goes through /key and /back, the
// real remote's path. Reachable only from lib/util/debug_remote_server.dart's
// handler, which a release build compiles away with the rest of the remote.
//
//   /pictures?state=1
//   /pictures?small=<channelId>&number=N.1&name=KBBB&antenna=1
//   /pictures?add=<channelId>&number=1234&name=CBS[&force=1]
//   (force=1 skips the memory admission only; the ceiling, the tuner rules,
//   the watch and the panel check stay on)
//   /pictures?full=<tile>    /pictures?back=1    /pictures?hear=<tile>
import 'dart:async';
import 'dart:io';

import '../playback/grid/grid_controller.dart';
import '../playback/two_pictures/two_pictures_controller.dart';
import '../playback/two_pictures/two_pictures_policy.dart';
import 'mtv_probe.dart';

SmallPictureChannel _channel(Map<String, String> q, String id) {
  final name = q['name'] ?? id;
  return SmallPictureChannel(
    id: id,
    name: name,
    number: q['number'],
    rawData: <String, dynamic>{'Id': id, 'Name': name, 'Type': 'TvChannel'},
    kind: q['antenna'] == '1'
        ? PictureSourceKind.antenna
        : PictureSourceKind.internet,
  );
}

/// One line: what two pictures and the grid hold now.
String debugPicturesState() {
  final two = TwoPicturesController.maybeInstance;
  final grid = GridController.maybeInstance;
  return 'small=${two?.isUp == true ? two!.smallChannel?.number ?? '?' : '-'} '
      '${grid?.describe() ?? 'grid=none'}';
}

Future<void> handleDebugPictures(HttpRequest req) async {
  final q = req.uri.queryParameters;
  String answer;
  try {
    final grid = GridController.instance;
    final two = TwoPicturesController.instance;
    if (q.containsKey('small')) {
      final ok = await two.showSmall(_channel(q, q['small']!), via: 'remote');
      answer = 'small ${ok ? 'ok' : 'refused'}';
    } else if (q.containsKey('add')) {
      final ok = await grid.addChannel(_channel(q, q['add']!),
          via: 'remote', debugIgnoreRoom: q['force'] == '1');
      answer = 'add ${ok ? 'ok' : 'refused'}';
    } else if (q.containsKey('full')) {
      await grid.fullScreen(int.tryParse(q['full']!) ?? 0);
      answer = 'full ok';
    } else if (q.containsKey('back')) {
      await grid.backToPictures();
      answer = 'back ${grid.isUp ? 'ok' : 'nothing to bring back'}';
    } else if (q.containsKey('remove')) {
      // Round 11: "Remove this picture"; remove=0 is the big picture, which
      // promotes a grid picture (the 10-31 leak path).
      await grid.remove(int.tryParse(q['remove']!) ?? 0);
      answer = 'remove ok';
    } else if (q.containsKey('closeSmall')) {
      // Round 12: the viewer's Close of the small picture (it fades out,
      // then its stream goes).
      await two.closeSmall();
      answer = 'closeSmall ok';
    } else if (q.containsKey('side')) {
      // Round 12: side by side and back, one motion each way.
      await two.setLayout(q['side'] == '1'
          ? TwoPicturesLayout.sideBySide
          : TwoPicturesLayout.bigAndSmall);
      answer = 'side ok';
    } else if (q.containsKey('hear')) {
      await grid.hear(int.tryParse(q['hear']!) ?? 0);
      answer = 'hear ok';
    } else {
      answer = 'state';
    }
  } catch (e) {
    answer = 'error $e';
  }
  final line = '$answer ${debugPicturesState()}';
  mtvProbe('MTV-REMOTE pictures $line');
  req.response.write(line);
  await req.response.close();
}
