#!/bin/bash
# Yerel AI Sohbet — tek tıkla başlatıcı (macOS)
# Çift tıklayınca: Ollama'yı başlatır, sayfayı sunar, tarayıcıyı açar.

cd "$(dirname "$0")" || exit 1

echo "🤖 Yerel AI Sohbet başlatılıyor..."

# Ollama kurulu mu?
if ! command -v ollama >/dev/null 2>&1; then
  echo "❌ Ollama kurulu değil. https://ollama.com/download adresinden kur."
  echo "   Sonra bir model indir:  ollama pull qwen2.5:3b"
  read -r -p "Kapatmak için Enter'a bas..."
  exit 1
fi

# Ollama zaten çalışıyor mu? Değilse CORS + ağ izniyle başlat (telefon da erişebilsin).
if ! curl -s http://localhost:11434/api/tags >/dev/null 2>&1; then
  echo "▶️  Ollama başlatılıyor (arka planda)..."
  OLLAMA_HOST=0.0.0.0 OLLAMA_ORIGINS="*" ollama serve >/tmp/ollama.log 2>&1 &
  # Hazır olmasını bekle
  for i in $(seq 1 20); do
    curl -s http://localhost:11434/api/tags >/dev/null 2>&1 && break
    sleep 0.5
  done
fi

# Hiç model yoksa uyar
if ! curl -s http://localhost:11434/api/tags | grep -q '"name"'; then
  echo "⚠️  Hiç model yok. Bir model indiriliyor: qwen2.5:3b (birkaç dakika sürebilir)"
  ollama pull qwen2.5:3b
fi

PORT=8765
LAN_IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)

echo "🌐 Bilgisayarda:  http://localhost:$PORT"
if [ -n "$LAN_IP" ]; then
  echo "📱 Telefonda (aynı Wi-Fi):  http://$LAN_IP:$PORT"
  echo "   → Telefonda ⚙︎ ile sunucu adresini gir:  http://$LAN_IP:11434"
fi
open "http://localhost:$PORT"

echo "✅ Hazır! Bu pencereyi kapatınca sunucu durur."
# Ağa açık sun ki telefon da erişebilsin
python3 -m http.server "$PORT" --bind 0.0.0.0
