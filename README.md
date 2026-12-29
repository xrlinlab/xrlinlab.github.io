# Xinrong Lin Lab

This repository contains the clean static HTML version of the Xinrong Lin Lab website.

## Site structure

- `index.html` — Research / homepage
- `people.html` — People
- `publications.html` — Publications
- `assets/css/style.css` — site styling
- `assets/js/main.js` — navigation and homepage slider
- `assets/images/` — locally stored website images
- `scripts/build_site.py` — migration / rebuild script that parses the current public source pages and regenerates semantic HTML

The published site is hosted with GitHub Pages at:

https://xrlinlab.github.io/

The old HTTrack/QFY/WordPress mirror files and mirroring workflow have been removed.

## Temporary website maintenance

Edit [maintenance-mode.txt](maintenance-mode.txt) on `main`:

- `on`: publish only the bilingual maintenance page and matching 404 page, plus hosting metadata. Original HTML, images, JavaScript and data stay in the repository and are excluded from the deployment artifact.
- `off`: restore the normal website using its current source files.

Committing the change triggers **Publish static website** automatically. Wait for the Pages deployment to succeed. The legacy rebuild workflow also honors this setting; while maintenance is on it skips regeneration and publishes only the maintenance artifact. Paper Radar data updates are not disabled by the setting.

This is a website publishing control, not private access control. Repository contents and previously cached copies may remain accessible. Avoid re-running historical deployments from before this switch was introduced, as they do not contain the maintenance check.
