# Changelog

All notable changes to geekho.me. Earlier entries were rebuilt from the git history.

## Unreleased

### Changed

- New header images for all six posts: isometric drawings of each device in one
  matching style, replacing the pixel-art ones. All are 1200x630, the 40:21
  shape the theme crops to; the NanoKVM Pro and PG2400P images were 1230x630
  and lost their edges. The old files stay in place so existing links and
  social previews keep working.

### Fixed

- Empty page titles on the Tags, Categories, Archives and About pages
  (`<title> | GeekHo.me`). `_layouts/default.html` was a copy of an older
  Chirpy layout that called `head.html` without `lang`, which the theme's tab
  titles need. The layout is now the Chirpy 7.6.0 one, plus the
  external-links script. This also makes `theme_mode: light` work again: the
  old copy set `data-mode`, but Chirpy 7 reads `data-bs-theme`.

## 2026-12-17

### Fixed

- Tag and category pages are now actually left out of `sitemap.xml`. The
  `sitemap: exclude:` block added on 2026-04-15 was never read (jekyll-sitemap
  has no such setting, and its YAML was mis-indented), so the sitemap kept
  listing 25 noindex pages, and Google Search Console flagged them (27 in
  all) as "Excluded by 'noindex' tag". The `/tags/` and `/categories/` tabs now set
  `sitemap: false`, and `_plugins/sitemap-exclude-archives.rb` does the same
  for the generated archive pages.

## 2026-05-07

- About page: added a title.

## 2026-04-15

- SEO: noindex meta tag on tag and category archive pages.
- SEO: attempted to exclude tag and category pages from the sitemap (fixed
  above).
- SEO: better meta descriptions for the NanoKVM and PG2400P posts; removed a
  duplicate H1 in the PG2400P post.

## 2025-10

- New posts: NanoKVM Pro Wi-Fi hotfix, TP-Link PG2400P reboot script.
- Giscus comments enabled.
- Typo, image and category fixes.

## 2025-09

- New post: enabling the RTSP server on TP-Link Tapo cameras.
- Image updates (explicit width and height), About page content, YouTube link.

## 2025-08

- Site launched on GitHub Pages with the Chirpy theme.
- Posts: Sonoff S26 Tasmota flashing, APC Smart-UPS monitoring, Bambu Lab P1S
  camera upgrade.
- jekyll-sitemap added; post filenames lower-cased; external links open in a
  new tab.
