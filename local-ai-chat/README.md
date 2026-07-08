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
