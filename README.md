# go.repvue.com

Custom landing pages, served as static files by Vercel.

Add a page: copy `_template/` to a new folder named for the URL slug
(`spring-promo/index.html` is served at `go.repvue.com/spring-promo`), then push to `main`.

## Tracking

Pages report to the Mixpanel User Production project (2864739). Keep the Mixpanel block
from the template on every page. Mark buttons and links with `data-track="short-name"`.

Events: `$mp_web_page_view` and `Landing CTA Click`, both with `site = go.repvue.com` and
`landing_page`. The token is not stored in this repo: the Vercel build injects it from the
`MIXPANEL_TOKEN` environment variable (`build.sh`).
