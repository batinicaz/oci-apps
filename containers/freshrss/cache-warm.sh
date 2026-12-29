#!/bin/sh
set -eu

feeds=$(php -r '
    foreach (glob("/users/*/db.sqlite") as $file) {
        $urls = (new PDO("sqlite:$file"))->query("SELECT url FROM feed WHERE url LIKE \"%makefulltextfeed%\"", PDO::FETCH_COLUMN, 0);
        foreach ($urls as $url) echo htmlspecialchars_decode($url), "\n";
    }')

# One slow feed must not fail the run.
echo "$feeds" | grep . | xargs -r -d '\n' -P 5 -n 1 curl -s -m 120 --retry 5 --retry-connrefused -o /dev/null || true
echo "Warmed $(echo "$feeds" | grep -c .) feeds"
