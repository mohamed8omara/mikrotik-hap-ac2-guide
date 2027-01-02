#!/usr/bin/env bash
# يبني دليل «إعداد راوتر MikroTik من الصفر» كـ PDF.
# المتطلبات: google-chrome (أو chromium) + خطوط Noto Sans و Noto Sans Arabic.
set -euo pipefail
cd "$(dirname "$0")"

cat part1.html part2.html part3.html part4.html > guide.html

google-chrome --headless --disable-gpu --no-sandbox \
  --no-pdf-header-footer --virtual-time-budget=4000 \
  --print-to-pdf="$PWD/guide.pdf" "file://$PWD/guide.html"

pdfinfo guide.pdf | egrep 'Pages|File size' || true
