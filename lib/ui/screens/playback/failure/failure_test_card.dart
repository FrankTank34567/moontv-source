/// The picture behind every failure card.
///
/// Drawn by `tools/make-brand-art.py --only failure` (failure_test_card)
/// since 2026-11-16, in place of an outside generation of the same design, so
/// the file is reproducible from this repo and no outside terms reach it.
///
/// T3 (the sunburst circle grid) is the agent-ranked first choice; the owner
/// has not picked yet. To swap to T6 change this one line, BUT T6 as staged is
/// 5504x3072, which is 1.79:1 and not 16:9; it needs a padded 1920x1080 file
/// under assets/images/failure/ first or BoxFit.cover will crop its edges.
///
/// The words are never baked into the picture. The card's bottom band (from
/// about 70 percent of its height down, measured on T3 at 519 of 745 logical)
/// is clear, and the overlay draws the sentence there.
///
/// A JPEG, not the PNG it was drawn as. The PNG was 1,442,483 bytes, most of
/// it spent losslessly keeping the background grain; this is 275,218 bytes,
/// 1920x1080, quality 90 with full-resolution colour (4:4:4) so the thin
/// coloured lines keep their edges, 44.4 dB PSNR against the PNG (TODO.md
/// 16659-16666). Re-encode any replacement the same way.
const String kFailureTestCardAsset = 'assets/images/failure/testcard_t3.jpg';
