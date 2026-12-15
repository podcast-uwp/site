#!/bin/sh
# script runs inside hugo container
echo " === generate pages ==="
cd /srv/hugo || exit 1
hugo
/srv/hugo/generate_rss.py
