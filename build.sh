mkdir -p public/assets public/audio
cp index.html public/index.html
for f in assets/*.b64; do base64 -d "$f" > "public/assets/$(basename "$f" .b64)"; done
for f in audio/*.b64; do base64 -d "$f" > "public/audio/$(basename "$f" .b64)"; done
