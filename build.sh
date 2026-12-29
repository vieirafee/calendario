mkdir -p public/assets/audio public/entrega
cp index.html public/index.html
cp entrega.html public/entrega.html
cp entrega/assinatura.html public/entrega/assinatura.html
cp entrega/casal.html public/entrega/casal.html
cp entrega/ano-completo.html public/entrega/ano-completo.html
cp entrega/3-meses.html public/entrega/3-meses.html
for f in assets/*.b64; do base64 -d "$f" > "public/assets/$(basename "$f" .b64)"; done
for f in assets/audio/*.b64; do base64 -d "$f" > "public/assets/audio/$(basename "$f" .b64)"; done
cp upsell.html public/upsell.html
cp downsell.html public/downsell.html
