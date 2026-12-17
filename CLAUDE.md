# go.repvue.com landing pages

Static landing pages served by Vercel (team: repvue). A push to `main` deploys to
https://go.repvue.com in about 30 seconds. `quota-meter/` is the reference page: copy its look
and structure when asked for a page "in the same style".

## Add a page

1. Copy `_template/` to a folder named for the URL slug, for example `spring-promo/`.
   It is served at `go.repvue.com/spring-promo`.
2. Edit `index.html`. Keep the Mixpanel block at the bottom of the template unchanged.
3. Work on a branch, not `main`. Vercel posts a preview URL on the branch. Check the page there
   (desktop and mobile), then merge to `main` to publish.

## Rules that have bitten us

- **Absolute asset paths.** `cleanUrls` serves `/slug` with no trailing slash, so relative paths
  break. Use `/slug/image.png`, never `image.png` or `./image.png`.
- **Tracking.** Never remove the Mixpanel block. Put `data-track="short-name"` on every link or
  button that should be counted. Events are `$mp_web_page_view` and `Landing CTA Click` in the
  User Production project (2864739), with `site = go.repvue.com` and `landing_page`.
- **The Mixpanel token is not in this repo and must never be.** The Vercel build replaces
  `__MIXPANEL_TOKEN__` from the `MIXPANEL_TOKEN` env var (`build.sh`). Leave the placeholder as is.
  This repo is public: no keys, tokens, customer data or unreleased numbers in any file or commit.
- **UTMs carry over by themselves.** Mixpanel keeps `utm_*` from the landing URL and the shared
  cookie carries them to www.repvue.com. Do not add UTMs to outbound links.
- **New pages start `noindex`.** Add `<meta name="robots" content="noindex,follow">` and a
  canonical tag. Only remove `noindex` when asked.
- **Test traffic is tagged.** When testing a tracked page, use `utm_source=claude_test` so it can
  be excluded from reporting. Mixpanel counts a visit as a Session Start only for a brand-new
  session (30 minutes of inactivity), so clear repvue.com cookies between tests.
- **Company data comes from RepVue, with a source line.** Say what the number is exactly, for
  example "highest OTE" (on-target earnings at 100% of quota), never "highest paying".
- **Style:** no em dashes in any copy. Match repvue.com buttons: background #0077cc, white text,
  16px, weight 500, radius 6px.

## Verify after publishing

Fetch the live page with a cache-busting query and confirm: expected text is present, no
`__MIXPANEL_TOKEN__` placeholder remains, and links point where intended.

## Files

- `_template/index.html`: starting point for a new page.
- `build.sh`, `vercel.json`: build and hosting config. Do not edit unless asked.
- `README.md`: human overview. `CLAUDE.md`: this file, not published to the site.
