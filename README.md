# 渝冬之旅 · Chongqing itinerary

Bilingual dashboard, four daily itineraries, journal, documents and expenses for Chongqing and Wulong, 16–19 December 2026. No build step required.

## Run locally

Open a terminal in this directory and run:

```sh
python -m http.server 8080
```

Open `http://localhost:8080/index.html` in your browser. Localhost is a secure context for service workers. For phone installation, deploy the contents of this directory to an HTTPS static host, open the resulting URL in Chrome (Android) or Safari (iOS), and choose Install / Add to Home Screen. The app must be loaded online once before relying on the service worker. The provided separate `chongqing-trip.html` is a portable, local-file edition, without service-worker installation.

**Privacy:** this itinerary contains exact travel dates, flights, accommodation and plans; the theatre order reference has been removed. Use private or access-controlled hosting, or explicitly accept that this itinerary is public before publishing. The app contains no analytics or cloud storage. Journal entries, attachments, expenses and preferences are stored locally. Back up records before clearing site data.

## Offline behaviour

The worker caches the HTML, manifest and app icons. The itinerary works offline. Live weather and interactive maps require connectivity. Leaflet, OpenStreetMap tiles, online map links and external fonts depend on network access; no bulk map tiles are cached. The app displays fallback diagrams if Leaflet cannot load or the basemap fails. Download or screenshot tickets and booking confirmations separately.

## Files

- `index.html` — interface, source itinerary, app logic and embedded hero photograph.
- `manifest.webmanifest` — install metadata, icon definitions and day shortcuts.
- `sw.js` — same-origin offline cache.
- `assets/` — panda hotpot icons.

## Verification

Test the overview and each daily itinerary in Chinese and English, then check offline launch after the service worker activates.

## GitHub Pages deployment

This version removes the theatre order reference from both language variants, but retains personal travel dates, flights and accommodation. `noindex` is only a request to search engines, not access control. To publish publicly, install Git and GitHub CLI, run `gh auth login`, then `bash deploy.sh` from this directory. The script asks for explicit public-publication consent, creates a new public repository, pushes the app and requests a Pages site from `main` / root. It refuses to overwrite an existing repository. If Pages creation is denied, use Settings → Pages → Deploy from a branch → `main` → `/ (root)` → Save. The script is not included in the committed files. For private hosting, do not run this public deployment script.
