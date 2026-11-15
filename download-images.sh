#!/bin/bash
# Copies the portfolio photos from the WordPress site into ./images and
# points the pages at the local copies. Run once:  bash download-images.sh
set -e
cd "$(dirname "$0")"
mkdir -p images
BASE="https://productreview63.wordpress.com/wp-content/uploads/2024/08"
FILES="17f8a243-db8d-4138-b135-c8b8c4860f54.jpg img_3913.jpg img_0363.jpg img_3915-1.jpg
img_3764-2.jpg img_3757-2.jpg img_3767.jpg img_2885-1.jpg img_0114-2.jpg image.png
img_3250-2-e1762025410393.jpg img_0141.jpg img_3322.jpg image.jpeg img_1660-2.jpg
img_1661-1.jpg img_1669-1.jpg img_3320-1.jpg capture-2.png"

for name in $FILES; do
    echo "Downloading $name"
    curl -fsSL -o "images/$name" "$BASE/$name?w=1600"
done

# Every download succeeded, so switch the pages to the local copies.
# (The og:image link stays absolute; link previews need a full address.)
for page in index.html trash-picking-robot.html; do
    sed -E '/og:image/!s#https://productreview63\.wordpress\.com/wp-content/uploads/2024/08/([^"?]+)(\?w=[0-9]+)?#images/\1#g' "$page" > "$page.tmp"
    mv "$page.tmp" "$page"
done

echo "Done: $(ls images | wc -l | tr -d ' ') photos saved to images/ and both pages updated."
