#!/bin/sh
# shellcheck shell=sh
set -eu

FEED_LIMIT="${FEED_LIMIT:-5}"
case "${FEED_LIMIT}" in
    '' | *[!0-9]*) echo "FEED_LIMIT must be numeric (got '${FEED_LIMIT}')" >&2; exit 1 ;;
esac

exec /lsiopy/bin/feed2toot -l "${FEED_LIMIT}" -c /config/feed2toot.ini
