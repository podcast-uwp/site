#!/bin/sh
# this script runs outside of container, on host

cd /srv/podcast-uwp || exit 1

git fetch;
LOCAL=$(git rev-parse HEAD);
REMOTE=$(git rev-parse '@{u}');

if [ -n "$LOCAL" ] && [ -n "$REMOTE" ] && [ "$LOCAL" != "$REMOTE" ]; then
    echo "$(date) git update detected"
    git pull origin master
    docker compose -f docker-compose-publisher.yml run --rm hugo
    echo "$(date) update completed"
fi