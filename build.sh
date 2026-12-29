mkdir -p public/assets/audio
cp index.html public/index.html
cp entrega.html public/entrega.html
for f in assets/*.b64; do base64 -d "$f" > "public/assets/$(basename "$f" .b64)"; done
for f in assets/audio/*.b64; do base64 -d "$f" > "public/assets/audio/$(basename "$f" .b64)"; done
