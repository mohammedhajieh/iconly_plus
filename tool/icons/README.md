# Iconly Plus original extension

50 original icon concepts in 3 styles. The JSON stores the vector design paths on a 24 × 24 grid. The SVG sprites and preview show the outlined artwork. `node tool/icons/build_extended.mjs` regenerates all three TTF fonts, the preview and individual SVGs from the pinned original font commit (no npm dependencies). The original outlines and glyph indices are retained; newly appended glyphs use U+E964–U+E995. The missing Light U+E915 mapping is restored by aliasing the original U+1F405 glyph. The SVG sources are development-only and excluded from the published archive.

`font_validation.json` records structural checks performed on the actual output: full legacy glyph bytes unchanged, old working cmap mappings unchanged, new glyph indices mapped and compressed coordinates identical to the uncompressed draft. Flutter analyze/build/test must still be run in a Flutter SDK environment before publishing.
