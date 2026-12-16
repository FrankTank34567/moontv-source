part of '../settings_side_panel.dart';

/// Settings > About > Demo credits: each film the demo plays, with its
/// licence, from the catalogue the demo is running on. Shown only in the
/// demo. Each row is focusable so the remote can move through the list.
class _DemoCreditsScreen extends StatelessWidget {
  const _DemoCreditsScreen();

  @override
  Widget build(BuildContext context) {
    final catalogue = DemoMode.instance.catalogue;
    return Scaffold(
      appBar: buildSettingsAppBar(context, const Text(DemoWords.creditsTitle)),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(DemoWords.creditsIntro, style: TextStyle(height: 1.45)),
          ),
          if (catalogue != null)
            adaptiveListSection(
              children: [
                for (final (index, film) in catalogue.films.indexed)
                  _TvSettingsListTile(
                    autofocus: index == 0,
                    leading: const Icon(Icons.movie_outlined),
                    title: Text('${film.name} (${film.year})'),
                    subtitle: Text(
                      '${DemoWords.creditLine(film.credit, film.licence)}'
                      '\n${film.licenceUrl}',
                    ),
                    trailing: const SizedBox.shrink(),
                    onTap: () {},
                  ),
              ],
            ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(
              DemoWords.artworkCredit,
              style: TextStyle(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}
