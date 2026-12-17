#!/bin/sh
# Copies the site into public/ and injects the Mixpanel token from the
# MIXPANEL_TOKEN environment variable (set in the Vercel project settings).
set -e
: "${MIXPANEL_TOKEN:?MIXPANEL_TOKEN is not set}"
rm -rf public
mkdir public
for f in $(ls -A | grep -v -e '^\.git$' -e '^public$' -e '^build\.sh$' -e '^vercel\.json$' -e '^README\.md$' -e '^CLAUDE\.md$'); do
  cp -R "$f" public/
done
find public -name '*.html' -exec sed -i.bak "s/__MIXPANEL_TOKEN__/$MIXPANEL_TOKEN/g" {} +
find public -name '*.bak' -delete
