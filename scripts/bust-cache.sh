#!/usr/bin/env bash
# Stamp style.css and main.js links in every page with a hash of their content,
# so a deploy never serves new HTML against a browser- or CDN-cached old CSS/JS.
# Run after changing assets/css/style.css or assets/js/main.js.
set -euo pipefail
cd "$(dirname "$0")/.."
css=$(md5sum assets/css/style.css | cut -c1-8)
js=$(md5sum assets/js/main.js | cut -c1-8)
find . -name '*.html' -not -path './assets/vendor/*' -not -path './_site/*' -print0 |
  xargs -0 sed -i -E \
    -e "s#(assets/css/style\.css)(\?v=[0-9a-f]+)?\"#\1?v=${css}\"#g" \
    -e "s#(assets/js/main\.js)(\?v=[0-9a-f]+)?\"#\1?v=${js}\"#g"
echo "style.css?v=${css}  main.js?v=${js}"
