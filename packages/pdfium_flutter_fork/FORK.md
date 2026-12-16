# pdfium_flutter, Moon TV fork

pdfium_flutter 0.2.1 (MIT, https://github.com/espresso3389/pdfrx), changed in
one place only: the iOS and macOS PDFium binary is chromium/8125
(espresso3389/pdfium-xcframework v158.0.8125.0-20261029-150241, SHA-256
4e83df9e096b98963070a91e1c8fe7252d5c3a80d505e8acfda3f18ac904230d, the build
pdfium_flutter 0.4.3 ships) instead of chromium/7811, for the PDFium fixes of
Chrome 145 to 158 (security review 2026-11-17). pdfium_flutter 0.4.x itself
needs Dart 3.13 and Flutter 3.47, newer than this app's toolchain.

Checked before the swap: every symbol the 7811 build exports is exported by
8125 (455 of 469; none removed), the iOS slice's minimum is iOS 13.0 in both,
PDFium's LICENSE is byte-identical at chromium/7811 and chromium/8125, and the
same third-party libraries are compiled in. `resolution: workspace` is removed
so the package resolves from a path.
