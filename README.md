# go.repvue.com

Custom landing pages, served as static files by Vercel (team: repvue). A push to `main`
deploys to go.repvue.com.

## Add a page

1. Create a branch.
2. Copy `_template/` to a new folder named for the URL slug
   (`spring-promo/index.html` is served at `go.repvue.com/spring-promo`).
3. Build the page. With Claude Code, open this repo and ask it to build the page; it reads
   `CLAUDE.md` for the rules. `quota-meter/` is the reference for the look.
4. Push the branch. Vercel comments a preview URL. Check it on desktop and mobile.
5. Merge to `main` to publish.

## Tracking

Pages report to the Mixpanel User Production project (2864739). Keep the Mixpanel block
from the template on every page. Mark buttons and links with `data-track="short-name"`.

Events: `$mp_web_page_view` and `Landing CTA Click`, both with `site = go.repvue.com` and
`landing_page`. The token is not stored in this repo: the Vercel build injects it from the
`MIXPANEL_TOKEN` environment variable (`build.sh`).

See `CLAUDE.md` for the full list of rules and gotchas.
