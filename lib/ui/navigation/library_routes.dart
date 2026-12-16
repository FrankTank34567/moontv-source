import '../../data/models/aggregated_library.dart';
import '../../util/game_library.dart';
import 'destinations.dart';

/// Where a library opens, decided by what kind of library it is.
///
/// The toolbar's dropdown, its inline Apple TV button and the bottom bar's
/// sheet each carry a copy of this decision as an if-chain, and they agree
/// today. The Libraries screen is a fourth caller, and rather than paste a
/// fourth copy the rule is written once here so the screen can be tested
/// against the same answer the other three give. The three shipped surfaces
/// are deliberately NOT rewritten to call this: they are tested code and this
/// change adds a screen, it does not refactor the nav.
///
/// Returns null for a live TV library. That one is not a route string: it is
/// [NavigationX.navigateToGuide], which seats Live TV underneath the guide so
/// Back lands on the picture rather than on the list (the owner, 2026-09-07: "the
/// interface should go home-livetv-guide"). A caller that gets null calls that
/// instead.
String? libraryRouteFor(AggregatedLibrary lib) {
  switch (lib.collectionType) {
    case 'music':
      return Destinations.musicLibrary(lib.id);
    case 'books':
    case 'audiobooks':
      return Destinations.bookLibrary(lib.id, collectionType: lib.collectionType);
    case 'livetv':
      return null;
    default:
      return gameOrLibraryRoute(
        lib.id,
        lib.collectionType,
        lib.name,
        serverId: lib.serverId,
      );
  }
}
