#!/bin/sh
apk update && apk add --no-cache curl jq

URL="https://api.chucknorris.io/jokes/random"
: "${DELAY:=10}"

# ensure output dir exists
mkdir -p /data

# initialize index.html if missing
if [ ! -f /data/index.html ]; then
    cat > /data/index.html <<'HTML'
<!doctype html>
<html>
<head><meta charset="utf-8"><title>case4 jokes</title></head>
<body>
<h1>Jokes</h1>
<ul id="jokes">
</ul>
</body>
</html>
HTML
fi

echo "will run every $DELAY seconds"

while true; do
    date="$(date '+%Y-%m-%d %H:%M:%S')"
    joke="$(curl -sL "$URL" | jq -r '.value')"
    # basic HTML escape
    esc="$(printf '%s' "$joke" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g')"
    # insert new list item before closing </ul>
    sed -i "/<\/ul>/i \<li>[$date] $esc</li>" /data/index.html
    echo "added joke at $date"
    sleep "$DELAY"
done