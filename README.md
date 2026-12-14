# 重庆四日 · Chongqing Trip Companion

Bilingual, static progressive web app for the supplied itinerary (16–19 December 2026). No account, API key, backend or build step is required. Original itinerary, images, source links, bookings, weather notes and estimates are retained; they have not been reverified or updated. Route schematics use the source's coordinates and straight lines, not real turn-by-turn directions.

## Run locally

Open a terminal in this directory and run:

```sh
python -m http.server 8080
```

Open `http://localhost:8080/index.html` in your browser. Localhost is a secure context for service workers. For phone installation, deploy the contents of this directory to an HTTPS static host, open the resulting URL in Chrome (Android) or Safari (iOS), and choose Install / Add to Home Screen. The app must be loaded online once before relying on the service worker. The provided separate `chongqing-trip.html` is a portable, local-file edition, without service-worker installation.

**Privacy:** this itinerary contains exact travel dates, flights, accommodation and plans; the theatre order reference has been removed. Use private or access-controlled hosting, or explicitly accept that this itinerary is public before publishing. The app contains no analytics or cloud storage. Trip progress, packing, spending and notes are stored in browser localStorage, separately for each device and site origin. Export a JSON backup before clearing browser data or changing devices. Import replaces existing records after confirmation.

## Offline behaviour

The worker caches the HTML, manifest and app icons. The itinerary, local tools and schematic route diagrams work without map services. Leaflet, OpenStreetMap tiles, online map links and external fonts depend on network access; no bulk map tiles are cached. The app displays fallback diagrams if Leaflet cannot load or the basemap fails. Download or screenshot tickets and booking confirmations separately.

## Files

- `index.html` — interface, source itinerary, app logic and embedded hero photograph.
- `manifest.webmanifest` — install metadata, icon definitions and day shortcuts.
- `sw.js` — same-origin offline cache.
- `assets/` — app icons derived from the supplied image assets.

## Verification

Inline scripts and worker passed Node.js syntax checks. Mobile Chromium isolated-document tests verified bilingual switching, section navigation, activity and packing toggles, expense entry and total, note entry, state writes via a simulated localStorage implementation, and offline schematic display with network requests blocked. Direct navigation to localhost and file URLs was blocked by the test environment's browser policy, so full service-worker installation, persistence across actual page reloads and live map requests could not be end-to-end verified. Check these on your target device before departure.

## GitHub Pages deployment

This version removes the theatre order reference from both language variants, but retains personal travel dates, flights and accommodation. `noindex` is only a request to search engines, not access control. To publish publicly, install Git and GitHub CLI, run `gh auth login`, then `bash deploy.sh` from this directory. The script asks for explicit public-publication consent, creates a new public repository, pushes the app and requests a Pages site from `main` / root. It refuses to overwrite an existing repository. If Pages creation is denied, use Settings → Pages → Deploy from a branch → `main` → `/ (root)` → Save. The script is not included in the committed files. For private hosting, do not run this public deployment script.
