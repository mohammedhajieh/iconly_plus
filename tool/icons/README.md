# Iconly Plus original extension

61 icon concepts in 3 styles. The JSON stores the vector design paths on a 24 × 24 grid. The SVG sprites and preview show the outlined artwork. `node tool/icons/build_extended.mjs` regenerates all three TTF fonts, the preview and individual SVGs from the pinned original font commit (no npm dependencies). The original outlines and glyph indices are retained; newly appended glyphs use U+E964–U+E9A0. The missing Light U+E915 mapping is restored by aliasing the original U+1F405 glyph; the public Dart constant retains U+1F405. The SVG sources are development-only and excluded from the published archive.

`font_validation.json` records structural checks performed on the actual output: full legacy glyph bytes unchanged, old working cmap mappings unchanged, new glyph indices mapped and previous glyph data byte-identical. Flutter analyze/build/test must still be run in a Flutter SDK environment before publishing.

Social brand representations are independently drawn monochrome artwork, not official logo files; respective trademarks belong to their owners. Check applicable brand guidelines before redistribution.
