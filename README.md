# Atlas AI — landing page

A single-page site for Atlas AI: soil sensors watch the water level below
ground, and a leaf photo check gives a plain crop-disease screening. Built with
Flutter for the web and designed to be hosted as static files.

## Run locally

```sh
flutter pub get
flutter run -d chrome
```

To preview a production build:

```sh
flutter build web --release
cd build/web
python -m http.server 8000
```

Then open <http://localhost:8000>.

## Deploy

Upload the contents of `build/web/` to any static host (Netlify, Cloudflare
Pages, GitHub Pages, S3, Nginx, …). The build uses a relative base href, so it
also works from a sub-folder:

```sh
flutter build web --release --base-href /atlas/
```

## Checks

```sh
flutter analyze
flutter test
```

## Structure

- `lib/landing_page.dart` — page shell, fixed navigation, scroll spy, dialog.
- `lib/sections/` — hero, intro, signals, how-it-works and app sections.
- `lib/widgets/` — shared buttons, illustrations, site chrome, leaf scan dialog.
- `lib/theme.dart` — colour and type tokens.
- `assets/images/` — hero photo, logo and illustration assets.
- `assets/fonts/` — bundled Sora and Inter fonts (no external font requests).
- `web/` — HTML shell with loading splash, metadata, manifest and icons.

All interactions are local: the leaf scan preview is a short in-browser demo
with a sample leaf, and the page makes no network requests at runtime.

> Atlas AI is a screening aid, not a diagnosis.
