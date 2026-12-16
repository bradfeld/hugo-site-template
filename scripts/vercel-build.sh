#!/usr/bin/env bash
# The Vercel build. vercel.json's buildCommand is just `bash scripts/vercel-build.sh` because Vercel
# rejects a buildCommand longer than 256 characters before building anything (PLA-4193). The
# hugo-common smoke workflow checks that limit, and that this file reaches Vercel.
#
# Production builds with hugo.toml's baseURL; every other deploy builds with its own URL, so previews
# stay noindex. Join any added step with && so a failure still fails the deploy.

if [ "$VERCEL_ENV" = production ]; then node_modules/.bin/hugo --gc --minify; else node_modules/.bin/hugo --gc --minify -b "https://$VERCEL_URL/"; fi
