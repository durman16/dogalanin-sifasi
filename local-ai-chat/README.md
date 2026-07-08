# Yerel AI Sohbet 🤖

MacBook'unda, **internete gitmeden**, tıpkı benim gibi soru sorup cevap alabileceğin
bir yapay zeka sohbet uygulaması. Arka planda senin bilgisayarında çalışan bir dil
modeli (LLM) kullanır — hiçbir veri dışarı çıkmaz, API anahtarı ve ücret gerekmez.

- `index.html` — tarayıcıda açılan sohbet arayüzü
- `baslat.command` — çift tıklayınca her şeyi çalıştıran kısayol (Mac)

---

## Kurulum (tek seferlik)

### 1. Ollama'yı kur
Ollama, modeli bilgisayarında çalıştıran ücretsiz programdır.

**Kolay yol:** https://ollama.com/download adresinden Mac sürümünü indir, kur.

**Ya da Terminal ile** (Homebrew varsa):
```bash
brew install ollama
```

### 2. Bir model indir
Terminal'i aç (Spotlight → "Terminal") ve şunu yaz:
```bash
ollama pull qwen2.5:3b
```
- `qwen2.5:3b` → küçük, hızlı, Türkçesi iyi. **Başlamak için ideal.**
- Bilgisayarın güçlüyse daha akıllısını da deneyebilirsin:
  ```bash
  ollama pull qwen2.5:7b      # daha akıllı, biraz daha yavaş
  ollama pull llama3.1:8b     # güçlü alternatif
  ```

> İndirme birkaç dakika sürebilir (model 2–5 GB). Bir kere iner, sonra internetsiz çalışır.

---

## Çalıştırma

### En kolay yol (Mac)
`baslat.command` dosyasına **çift tıkla**. Her şeyi otomatik başlatır ve tarayıcıyı açar.

> İlk açılışta "geliştirici doğrulanamadı" uyarısı çıkarsa: dosyaya **sağ tık → Aç** de.

### Elle çalıştırma (istersen)
Terminal'de bu klasörün içindeyken:
```bash
# 1) Ollama'yı CORS izniyle başlat (arka planda kalsın):
OLLAMA_ORIGINS="*" ollama serve &

# 2) Sayfayı yerel bir sunucuyla aç:
python3 -m http.server 8765
```
Sonra tarayıcıda **http://localhost:8765** adresine git.

---

## Kullanım
- Alttaki kutuya sorunu yaz, **Enter** ile gönder (**Shift+Enter** = alt satır).
- Sağ üstten **model** değiştirebilirsin (indirdiğin modeller listelenir).
- Sol üstteki nokta **yeşilse** her şey hazır, **kırmızıysa** Ollama çalışmıyor demektir.

---

## Sık karşılaşılan sorunlar

| Belirti | Çözüm |
|--------|-------|
| Nokta kırmızı, "bağlanılamadı" | Ollama çalışmıyor. `OLLAMA_ORIGINS="*" ollama serve` çalıştır. |
| "Hiç model bulunamadı" | `ollama pull qwen2.5:3b` ile model indir. |
| Cevaplar çok yavaş | Daha küçük model kullan (`qwen2.5:3b`) ya da başka ağır uygulamaları kapat. |
| Sayfa `file://` açıldı, çalışmıyor | `baslat.command` kullan ya da `python3 -m http.server` ile aç. |

---

## 📱 Telefonda kullanma (PWA)

Aynı arayüzü telefonunda **uygulama gibi** kullanabilirsin. Telefon "beyni" taşımaz;
sadece PC'ndeki Ollama'ya bağlanıp cevabı gösterir. Telefon ve PC **aynı Wi-Fi'da** olmalı.

### 1. PC'de Ollama'yı dışa aç
Telefonun erişebilmesi için Ollama'yı sadece localhost yerine tüm ağa aç:
```bash
OLLAMA_HOST=0.0.0.0 OLLAMA_ORIGINS="*" ollama serve
```
Ve arayüzü ağdan erişilebilir sun (bu klasörde):
```bash
python3 -m http.server 8765 --bind 0.0.0.0
```

### 2. PC'nin IP adresini öğren
PC'de Terminal:
```bash
ipconfig getifaddr en0     # Wi-Fi IP'si, örn. 192.168.1.42
```

### 3. Telefonda aç
- Telefon tarayıcısında (Safari/Chrome):  `http://192.168.1.42:8765`  *(kendi IP'nle)*
- Sağ üstteki **⚙︎** düğmesine bas, sunucu adresini gir:  `http://192.168.1.42:11434`
- **Uygulama gibi kurmak için:**
  - **iPhone (Safari):** Paylaş → **Ana Ekrana Ekle**
  - **Android (Chrome):** ⋮ menü → **Uygulamayı yükle / Ana ekrana ekle**

Artık ana ekranında simgesi olur, tam ekran açılır. 🎉

> **Evin dışından da erişmek** istersen (farklı ağ), doğrudan IP çalışmaz.
> Güvenli yolu **Tailscale**'dir (ücretsiz, PC + telefonu özel ağda buluşturur).
> İstersen onun kurulumunu da anlatırım.

> ⚠️ **Güvenlik:** `0.0.0.0` sadece güvendiğin ev ağında kullan. Ollama'yı modem/port
> yönlendirmesiyle doğrudan internete açma — kötüye kullanılabilir.

---

## Nasıl çalışıyor? (kısaca)
```
Sen soru yazarsın
     ↓
index.html  →  http://localhost:11434  (Ollama)
     ↓
MacBook'undaki model cevabı üretir
     ↓
Cevap ekranda canlı yazılır
```
Her şey senin bilgisayarında olur. İnternet yok, sunucu yok, ücret yok.
