# references/

Local source archive. Do not cite a paper from memory; cite one of these
paths or add the source first.

## Layout

- `papers/` - archived PDFs.
- `source/` - source bundles, usually arXiv TeX tarballs.
- `text/` - short extracted source sections under the 200-line target.
- `metadata/` - metadata for sources not fully acquired yet.
- `manifest/SOURCES.md` - bibliography, URLs, retrieval notes, and SHA256.

Raw PDFs and source tarballs are the archival ground truth. Text excerpts are
helpers, not replacements. They are intentionally ignored by git for public
pushes; use `references/manifest/SOURCES.md` to reconstruct the local archive.
