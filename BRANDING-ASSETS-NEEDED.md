# SnipePDF branding assets — status

Done (from `logo-assets-export/Craft/`):

- `SNIPEPDF-icon.png` → `assets/app-icon/` (hicolor PNGs, `snipepdf.ico`, `snipepdf.icns`, nightly variants)
- `SNIPESPDF-WORD.png` → `docs/brand/snipepdf-wordmark.png`
- `docs/brand/snipepdf-icon.png`, `snipe-mark.svg`, `snipe-logo.svg`, `snipe-logo-white.svg` (SVG wrappers embedding the raster masters — the app's `brand.rs`/`about.rs` embed the SVGs directly)

Notes:

- `assets/app-icon/snipepdf.svg` and `snipepdf-small.svg` are still the original lion vector masters; the derived raster icons carry the new SnipePDF art.
- If real vector Snipe masters land later, replace the three `snipe-*.svg` wrappers with true vectors and refresh `ATTRIBUTION.toml` sha256s (`cargo xtask assets --write`).
